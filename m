From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liborigin: init at 3.0.4
Date: Fri, 21 Aug 2026 15:03:50 +0000
Message-ID: <554055.rc3831314083@nixpkgs.nixlore.dev>
In-Reply-To: <554055.patch.1b389db19928@nixpkgs.nixlore.dev>
References: <554055@nixpkgs.nixlore.dev> <554055.patch.1b389db19928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554055#discussion_r3831314083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liborigin/package.nix b/pkgs/by-name/li/liborigin/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    homepage = "https://sourceforge.net/projects/liborigin";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [
> +      AhmedAmr
> +    ];
> +    teams = with lib.teams; [ ngi ];
> +    platforms = lib.platforms.all;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

fromSource should not be set
