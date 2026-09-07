From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Mon, 07 Sep 2026 02:41:27 +0000
Message-ID: <552984.rc3946171298@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3946171298
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  meta = {
> +    description = "Aurral is the Lidarr companion for self-hosted music discovery";
> +    mainProgram = "aurral";
> +    homepage = "https://aurral.org";
> +    changelog = "https://github.com/lklynet/aurral/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

We should probably tighten it further to just x86 and aarch64 linux: some bundled packages ship prebuilds for these architectures only.
