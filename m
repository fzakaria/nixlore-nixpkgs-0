From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] atopile: 0.12.5 -> 0.15.9
Date: Fri, 13 Nov 2026 00:10:09 +0000
Message-ID: <532805.rc4558069743@nixpkgs.nixlore.dev>
In-Reply-To: <532805.patch.074328c8cf00@nixpkgs.nixlore.dev>
References: <532805@nixpkgs.nixlore.dev> <532805.patch.074328c8cf00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532805#discussion_r4558069743
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyaaf2/default.nix b/pkgs/development/python-modules/pyaaf2/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Module for reading and writing Advanced Authoring Format (AAF) files";
> +    homepage = "https://github.com/markreidvfx/pyaaf2";
> +    changelog = "https://github.com/markreidvfx/pyaaf2/releases/tag/${version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

Add yourself as maintainer, no?
