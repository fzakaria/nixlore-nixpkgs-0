From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] installAgentSkills: init hook and convert various
Date: Thu, 03 Sep 2026 12:43:51 +0000
Message-ID: <558216.rc3924639109@nixpkgs.nixlore.dev>
In-Reply-To: <558216.rc3893713979@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev> <558216.rc3893713979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216#discussion_r3924639109
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installAgentSkills/setup-hook.sh b/pkgs/by-name/in/installAgentSkills/setup-hook.sh
> @@ -0,0 +1,75 @@
> [...]
> +  if [ -e "$destdir/$1" ]; then
> +    nixErrorLog "error: $destdir/$1 already exists"
> +    exit 1
> +  fi
> +
> +  nixInfoLog "installing skill $1"
> +  mkdir -p "$destdir"
> +  cp -RL "$1" "$destdir"

Ah yes sorry I did these out of order. Nice catch. Thanks
