From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-tools: 0.11.3 -> 0.21.1, update source
Date: Sat, 19 Sep 2026 16:49:46 +0000
Message-ID: <563727.rc4053870295@nixpkgs.nixlore.dev>
In-Reply-To: <563727.rc4053693420@nixpkgs.nixlore.dev>
References: <563727@nixpkgs.nixlore.dev> <563727.rc4053693420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563727#discussion_r4053870295
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cortex-tools/package.nix b/pkgs/by-name/co/cortex-tools/package.nix
> @@ -10,13 +10,13 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "grafana-cold-storage";
> +    owner = "cortexproject";
>      repo = "cortex-tools";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-+GWUC+lnCn5Nw2WytSvW/UsIMmMelCCsnKdBCHuue24=";
> +    hash = "sha256-TOD5QkZCkgyM2WAwx2BPFqFEfLJO5u867bPW3Y3CTnc=";
>    };

annoyingly https://repology.org/projects/?search=cortex-tools is down for me at the moment, so checking if other package repositories have switched or not proves difficult
