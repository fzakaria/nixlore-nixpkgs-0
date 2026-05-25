From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] funkwhale: init at 2.0.18; nixos/funkwhale: init module
Date: Mon, 25 May 2026 08:20:50 +0000
Message-ID: <512046.rc3296933378@nixpkgs.nixlore.dev>
In-Reply-To: <512046.patch.52725b44b695@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev> <512046.patch.52725b44b695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046#discussion_r3296933378
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/funkwhale/package.nix b/pkgs/by-name/fu/funkwhale/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +    description = "Federated platform for audio streaming, exploration, and publishing";
> +    homepage = "https://www.funkwhale.audio/";
> +    downloadPage = "https://dev.funkwhale.audio/funkwhale/funkwhale";
> +    changelog = "https://docs.funkwhale.audio/changelog.html";
> +    license = lib.licenses.agpl3Only;
> +    teams = [ lib.teams.ngi ];
> +    mainProgram = "funkwhale-manage";
> +  };

Why is this in a `let ... in` block when it doesn't repeat?
