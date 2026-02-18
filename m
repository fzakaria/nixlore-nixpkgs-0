From: "LeFaucheur0769" <LeFaucheur0769@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustfetch: init at 0.2.0
Date: Wed, 18 Feb 2026 10:37:07 +0000
Message-ID: <491498.rc2821586804@nixpkgs.nixlore.dev>
In-Reply-To: <491498.rc2821160831@nixpkgs.nixlore.dev>
References: <491498@nixpkgs.nixlore.dev> <491498.rc2821160831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491498#discussion_r2821586804
X-GitHub-Login: LeFaucheur0769
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfetch/package.nix b/pkgs/by-name/ru/rustfetch/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    homepage = "https://github.com/lemuray/rustfetch";
> +    license = lib.licenses.mit;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];

It's some remains from the old extract config because the archives were named strangely but thanks didn't know i can do that
