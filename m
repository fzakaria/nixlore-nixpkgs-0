From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comigo: init at 1.2.30
Date: Mon, 11 May 2026 06:31:03 +0000
Message-ID: <518908.rc3216744959@nixpkgs.nixlore.dev>
In-Reply-To: <518908.patch.93a095e5c6cb@nixpkgs.nixlore.dev>
References: <518908@nixpkgs.nixlore.dev> <518908.patch.93a095e5c6cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518908#discussion_r3216744959
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comigo/package.nix b/pkgs/by-name/co/comigo/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  __structuredAttrs = true;
> +
> +  meta = {

Remember to add `meta.platforms` c:
if no platform is specified, the package [does not have prebuilt binaries](<https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms>)
