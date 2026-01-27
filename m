From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: Init at 0.2.2
Date: Tue, 27 Jan 2026 19:13:38 +0000
Message-ID: <434560.rc2733464627@nixpkgs.nixlore.dev>
In-Reply-To: <434560.patch.0faf4787f665@nixpkgs.nixlore.dev>
References: <434560@nixpkgs.nixlore.dev> <434560.patch.0faf4787f665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434560#discussion_r2733464627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    repo = "hid-fanatecff";
> +    tag = finalAttrs.version;
> +    hash = "sha256-aVuTnrxw7zWMZ1U21DUKDvcYlIp7iHJHaX8ijmUd/TE=";
> +  };
> +
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +
> +  patchPhase = ''

Please use postPatch to not break patches
