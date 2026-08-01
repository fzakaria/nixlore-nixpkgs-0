From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple64-netplay-server: 2025.03.1 -> 1.0.39, renamed to gopher64-netplay-server
Date: Sat, 01 Aug 2026 21:06:29 +0000
Message-ID: <548174.rc3696638350@nixpkgs.nixlore.dev>
In-Reply-To: <548174.patch.d88f1e8dd05f@nixpkgs.nixlore.dev>
References: <548174@nixpkgs.nixlore.dev> <548174.patch.d88f1e8dd05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548174#discussion_r3696638350
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopher64-netplay-server/package.nix b/pkgs/by-name/go/gopher64-netplay-server/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-LlCM1MO6cK8rOAyt93zXOuSo/iGbNWNh3Wj01lmAhQk=";
> +  };
> +
> +  vendorHash = "sha256-abXUtF92o73lKXJdsbrQsTEo18HUc3CP23wrgTXwN84=";
> +
> +  meta = {
> +    description = "Dedicated server for simple64 netplay";

Maybe change to
"Dedicated netplay server for gopher64, simple64 and RMG"
