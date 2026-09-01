From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Tue, 01 Sep 2026 18:49:25 +0000
Message-ID: <552984.rc3907307930@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3907307930
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  meta = {
> +    description = "Aurral is the Lidarr companion for self-hosted music discovery";
> +    mainProgram = "aurral";
> +    homepage = "https://aurral.org";
> +    changelog = "https://github.com/lklynet/aurral/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ hougo ];

Since new versions are coming frequently I could help as well with version updates, in case you wish to add me as well as maintainer.
