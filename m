From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] installAgentSkills: init hook and convert various
Date: Mon, 31 Aug 2026 05:18:56 +0000
Message-ID: <558216.rc3891896569@nixpkgs.nixlore.dev>
In-Reply-To: <558216.rc3891542647@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev> <558216.rc3891542647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216#discussion_r3891896569
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installAgentSkills/setup-hook.sh b/pkgs/by-name/in/installAgentSkills/setup-hook.sh
> @@ -0,0 +1,66 @@
> [...]
> +  if [ -z "${pname}" ]; then
> +    nixErrorLog "error: variable pname is unset"
> +    exit 1
> +  fi
> +
> +  nixInfoLog "installing skill $1"
> +  mkdir -p "$out/share/skills/${pname}"
> +  cp -RL "$1" "$out/share/skills/${pname}/"

nice catch.
