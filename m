From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwi: init at 0.2.0
Date: Mon, 30 Nov 2026 20:15:34 +0000
Message-ID: <581960.rc4744902512@nixpkgs.nixlore.dev>
In-Reply-To: <581960.patch.edbbbf77ce7b@nixpkgs.nixlore.dev>
References: <581960@nixpkgs.nixlore.dev> <581960.patch.edbbbf77ce7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581960#discussion_r4744902512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kw/kwi/package.nix b/pkgs/by-name/kw/kwi/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +          gpl2Only
> +          gpl3Only
> +          gpl3Plus # KDE-Accepted-GPL
> +        ])
> +      ]);
> +    maintainers = with lib.maintainers; [ sandarukasa ];
> +    mainProgram = "kwi";
> +    platforms = lib.intersectLists libghostty-vt.meta.platforms kdePackages.kwindowsystem.meta.platforms; # crude approximation

kwindowsystem only supports linux right now, so we can just simplify this to linux.
