From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wooting-bg-service: init at 0.4.8
Date: Sun, 07 Jun 2026 15:35:34 +0000
Message-ID: <529138.rc3369612208@nixpkgs.nixlore.dev>
In-Reply-To: <529138.patch.72f663e926e1@nixpkgs.nixlore.dev>
References: <529138@nixpkgs.nixlore.dev> <529138.patch.72f663e926e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529138#discussion_r3369612208
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wooting-bg-service/package.nix b/pkgs/by-name/wo/wooting-bg-service/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  selectSystem =
> +    attrs:
> +    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +
> +  platform = lib.splitString "-" stdenv.hostPlatform.system;
> +  version = "0.4.8";
> +
> +  # aarch64 is not supported yet

If it is not supported yet, I would remove the comments for now.
