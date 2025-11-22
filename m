From: "Dvd-Znf" <Dvd-Znf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrsc-launcher: init at 5.29.0
Date: Sat, 22 Nov 2025 03:49:58 +0000
Message-ID: <460098.rc2551951365@nixpkgs.nixlore.dev>
In-Reply-To: <460098.patch.8476942144c7@nixpkgs.nixlore.dev>
References: <460098@nixpkgs.nixlore.dev> <460098.patch.8476942144c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460098#discussion_r2551951365
X-GitHub-Login: Dvd-Znf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrsc-launcher/package.nix b/pkgs/by-name/op/openrsc-launcher/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  meta = {
> +    description = "Free, open-source launcher for various Classic (2001-2004) RSC servers";
> +    homepage = "https://rsc.vet/";
> +    license = lib.licenses.agpl3Only;
> +    platforms = jdk8.meta.platforms;
> +    mainProgram = "openrsc";
> +  };

Add yourself to meta.maintainers :3
You'll have to make a separate commit to also add yourself to `maintainer-list.nix` before the init commit
Look for the relevant sections in contributing docs
