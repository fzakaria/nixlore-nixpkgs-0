From: "ConcurAc" <ConcurAc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Fri, 08 May 2026 01:19:45 +0000
Message-ID: <516038.rc3205645398@nixpkgs.nixlore.dev>
In-Reply-To: <516038.rc3205244213@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev> <516038.rc3205244213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#discussion_r3205645398
X-GitHub-Login: ConcurAc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retrom/update.sh b/pkgs/by-name/re/retrom/update.sh
> @@ -0,0 +1,73 @@
> [...]
> +
> +nixpkgs="$PWD"
> +
> +attrPath="retrom"
> +file="pkgs/by-name/${attrPath:0:2}/$attrPath/package.nix"
> +
> +retromReleaseUrl="https://api.github.com/repos/JMBeresford/retrom/releases/latest"
> +retromRelease=$(curl --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} $retromReleaseUrl)

@SuperSandro2000 Thank you for reviewing. Could you advise me on this change? 
I had initially split this across lines because I thought it improved readability.
