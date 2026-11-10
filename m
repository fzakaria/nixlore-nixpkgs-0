From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trios: init at 1.7.0
Date: Tue, 10 Nov 2026 17:20:23 +0000
Message-ID: <581925.rc4528129752@nixpkgs.nixlore.dev>
In-Reply-To: <581925.patch.4d4b4f706354@nixpkgs.nixlore.dev>
References: <581925@nixpkgs.nixlore.dev> <581925.patch.4d4b4f706354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925#discussion_r4528129752
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trios/package.nix b/pkgs/by-name/tr/trios/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +      }
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Mod manager for the game Starsector";
> +    homepage = "https://github.com/wispborne/TriOS";
> +    changelog = "https://github.com/wispborne/TriOS/releases";

`.../releases/${version}`. Not just general list of releases, point directly to the current one.
