From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matuwall: init at 0.3.2
Date: Fri, 30 Oct 2026 15:18:34 +0000
Message-ID: <580939.rc4425228667@nixpkgs.nixlore.dev>
In-Reply-To: <580939.patch.4da66e47f903@nixpkgs.nixlore.dev>
References: <580939@nixpkgs.nixlore.dev> <580939.patch.4da66e47f903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580939#discussion_r4425228667
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matuwall/package.nix b/pkgs/by-name/ma/matuwall/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    owner = "naurissteins";
> +    repo = "Matuwall";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-oTiojaIBfTxOWDRu4mckEwpvd040Gg4oeFWw20C6kd4=";
> +  };
> +
> +  strictDeps = true;
> +  depsBuildBuild = [ pkg-config ];

This is redundant with adding pkg config to native build inputs no?
