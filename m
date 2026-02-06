From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Fri, 06 Feb 2026 20:19:34 +0000
Message-ID: <485453.rc2775862974@nixpkgs.nixlore.dev>
In-Reply-To: <485453.rc2766817849@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.rc2766817849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2775862974
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/secrets.nix b/lib/contracts/secrets.nix
> @@ -0,0 +1,104 @@
> [...]
> +      default = {
> +        inherit
> +          mode
> +          owner
> +          group
> +          restartUnits
> +          ;
> +      };

Indeed. I even had done that for the fileBackup contract already. I changed that in the [last commit](https://github.com/NixOS/nixpkgs/compare/0f2e463b3eef46c609b67fa08d383ea5b6be7971..3fb7107833d554c3884c449b040f245b5d0aa10b).
