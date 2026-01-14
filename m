From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Wed, 14 Jan 2026 11:46:38 +0000
Message-ID: <475728.rc2690121842@nixpkgs.nixlore.dev>
In-Reply-To: <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2690121842
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "kekeimiku";
> +      repo = "PointerSearcher-X";
> +      rev = "ba2b5eab4856aa4ffb3ece0bd2c7d0917fa4e6ce"; # last commit on pince_fix_32 branch
> +      hash = "sha256-skOM2dx+u7dYbWywaC8dtUuJuXzc4Mm6skBbMfaTwfY=";
> +    };
> +
> +    cargoPatches = [ ./libptrscan-add-cargo-lock.patch ];

Consider using `cargoLock.lockFile` like in https://github.com/kuflierl/NUR/commit/14a8d331dc7bf96951dc5940575299f966b4ec9d
