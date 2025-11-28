From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undock: init at 0.10.0
Date: Fri, 28 Nov 2025 08:15:02 +0000
Message-ID: <465564.rc2570774373@nixpkgs.nixlore.dev>
In-Reply-To: <465564.rc2569886964@nixpkgs.nixlore.dev>
References: <465564@nixpkgs.nixlore.dev> <465564.rc2569886964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465564#discussion_r2570774373
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undock/package.nix b/pkgs/by-name/un/undock/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    description = "Extract contents of a container image in a local folder";
> +    homepage = "https://crazymax.dev/undock/";
> +    license = licenses.mit;
> +    mainProgram = "undock";
> +    maintainers = with lib.maintainers; [
> +      nolith
> +    ];
> +    platforms = lib.platforms.all;

I explicitly added it because it's mentioned in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages both in the guidelines for new packages and reviewers for new packages.

Should I do another PR to explicitly say that it's necessary only if not `platforms = lib.platforms.all;`?
