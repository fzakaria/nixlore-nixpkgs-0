From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudita-center: init at 3.2.0
Date: Mon, 29 Sep 2025 01:40:04 +0000
Message-ID: <446727.rc2386500954@nixpkgs.nixlore.dev>
In-Reply-To: <446727.patch.89fe37f31dc9@nixpkgs.nixlore.dev>
References: <446727@nixpkgs.nixlore.dev> <446727.patch.89fe37f31dc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446727#discussion_r2386500954
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mudita-center/package.nix b/pkgs/by-name/mu/mudita-center/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +          url = "https://github.com/mudita/mudita-center/releases/download/${version}/Mudita-Center.AppImage";
> +          hash = "sha256-8eRDtUgK6ATTaQ/o1IJNbB5X0gO0lUcDbRo+LQvTun0=";
> +        };
> +      }
> +      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.system}");
> +
> +  meta = {
> +    description = "Mudita Center Electron App. Expand and update the features of Mudita Pure, while using your computer.";

Be short, just one sentence.
Not end with a period
