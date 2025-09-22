From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update: 1.12.1 -> 1.13.0
Date: Mon, 22 Sep 2025 14:43:51 +0000
Message-ID: <443899.c3319493868@nixpkgs.nixlore.dev>
In-Reply-To: <443899@nixpkgs.nixlore.dev>
References: <443899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443899#issuecomment-3319493868
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this update regressed `fetchFromGitHub`. I get paths now instead of hashes. Reverting to 0.12.1 resolves the issue for me.
> 
> ```diff
> -    hash = "sha256-rfCwMn2msiRoIvhsdK6hyp3BjDy5AGziX4Or0cb9bKc=";
> +    hash = "path: /nix/store/6dbnr03nv862rmk208s84jmdr92y9bca-source";
> ```

cc @Mic92
