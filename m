From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomm: init at 0.15.2
Date: Fri, 30 Oct 2026 16:18:11 +0000
Message-ID: <581037.rc4425849391@nixpkgs.nixlore.dev>
In-Reply-To: <581037.patch.d45de89a0cc4@nixpkgs.nixlore.dev>
References: <581037@nixpkgs.nixlore.dev> <581037.patch.d45de89a0cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581037#discussion_r4425849391
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomm/package.nix b/pkgs/by-name/no/nomm/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  gobject-introspection,
> +  python3,
> +  python3Packages,
> +}:
> +
> +python3.pkgs.buildPythonApplication (finalAttrs: {
> +  pname = "nomm";
> +  version = "0.14.3";

0.15.0 is out
