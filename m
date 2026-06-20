From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bnnumerizer: migrate to pyproject
Date: Sat, 20 Jun 2026 06:33:43 +0000
Message-ID: <528825.rc3445581985@nixpkgs.nixlore.dev>
In-Reply-To: <528825.rc3431920603@nixpkgs.nixlore.dev>
References: <528825@nixpkgs.nixlore.dev> <528825.rc3431920603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528825#discussion_r3445581985
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bnnumerizer/default.nix b/pkgs/development/python-modules/bnnumerizer/default.nix
> @@ -2,18 +2,23 @@
> [...]
>      hash = "sha256-Qd9v0Le1GqTsR3a2ZDzt6+5f0R4zXX1W1KIMCFFeXw0=";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    pythonImportsCheck = [ "bnnumerizer" ];
>  
>    # https://github.com/mnansary/bnUnicodeNormalizer/issues/10

Look like that issue is not related to check/test at all. Idk why it's there. (eventho upstream closes the issue the github tagging is still not implemented)
