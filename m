From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t-lang: init at 0.3.1
Date: Sat, 31 Jan 2026 00:46:49 +0000
Message-ID: <484620.rc2748597070@nixpkgs.nixlore.dev>
In-Reply-To: <484620.rc2748041182@nixpkgs.nixlore.dev>
References: <484620@nixpkgs.nixlore.dev> <484620.rc2748041182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484620#discussion_r2748597070
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t-/t-lang/package.nix b/pkgs/by-name/t-/t-lang/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-/sIHiI+bPf38on7kaMk+Mm3A3Mn8k9B+r5LK9KYptuE=";
> +  };
> +
> +  cargoHash = "sha256-86T8rOKXx6agZw6xu10YVCgP+dyuodCW1ZZlimQFcFk=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

Ah, right. I always forget about the language ecosystem defaults and fallbacks.
