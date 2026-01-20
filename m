From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] android-image-kitchen: init at 0-unstable-2025-10-17
Date: Tue, 20 Jan 2026 07:25:58 +0000
Message-ID: <449137.rc2707087916@nixpkgs.nixlore.dev>
In-Reply-To: <449137.rc2646176564@nixpkgs.nixlore.dev>
References: <449137@nixpkgs.nixlore.dev> <449137.rc2646176564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449137#discussion_r2707087916
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-image-kitchen/package.nix b/pkgs/by-name/an/android-image-kitchen/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +  meta = {
> +    description = "Unpack & repack Android boot files";
> +    homepage = "https://github.com/SebaUbuntu/AIK-Linux-mirror";
> +    # No license specified in the repository

I have updated the licenses from unfree to free. Considering that these tools are meant for developing open source custom ROMs for Android devices I would like to avoid using the unfree license.
