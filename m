From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnparser: init at 1.14.2
Date: Sun, 05 Apr 2026 06:25:49 +0000
Message-ID: <506869.rc3036481825@nixpkgs.nixlore.dev>
In-Reply-To: <506869.rc3036450162@nixpkgs.nixlore.dev>
References: <506869@nixpkgs.nixlore.dev> <506869.rc3036450162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506869#discussion_r3036481825
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnparser/package.nix b/pkgs/by-name/gn/gnparser/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/gnames/gnparser/ent/version.Version=${version}"
> +  ];
> +
> +  doCheck = false;

Let me double-check. In the case of `gnfinder` (#506865) it is because the tests rely on some test data that wasn't in the repo, but at least it deserves a comment then.
