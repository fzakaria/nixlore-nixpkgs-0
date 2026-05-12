From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] license-plist: init at 3.27.7
Date: Tue, 12 May 2026 11:24:44 +0000
Message-ID: <519335.rc3225965052@nixpkgs.nixlore.dev>
In-Reply-To: <519335.patch.9b556d8f14f8@nixpkgs.nixlore.dev>
References: <519335@nixpkgs.nixlore.dev> <519335.patch.9b556d8f14f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519335#discussion_r3225965052
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/license-plist/package.nix b/pkgs/by-name/li/license-plist/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/mono0926/LicensePlist/releases/download/${finalAttrs.version}/portable_licenseplist.zip";
> +    hash = "sha256-HXS5yEFtWji1q7HkeOxZaA7mOTONw78TY4aGICa5+GA=";
> +  };

If you use fetchzip then you don't need to add unzip to nativeBuildInputs.
