From: "lethargii" <lethargii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomm: init at 0.15.2
Date: Sun, 29 Nov 2026 09:32:16 +0000
Message-ID: <581037.rc4730836019@nixpkgs.nixlore.dev>
In-Reply-To: <581037.rc4724316933@nixpkgs.nixlore.dev>
References: <581037@nixpkgs.nixlore.dev> <581037.rc4724316933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581037#discussion_r4730836019
X-GitHub-Login: lethargii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomm/package.nix b/pkgs/by-name/no/nomm/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  gobject-introspection,
> +  python3,
> +  python3Packages,
> +}:
> +
> +python3.pkgs.buildPythonApplication (finalAttrs: {
> +  pname = "nomm";
> +  version = "0.15.0";

Done!
