From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpsec: init at 1.2.5
Date: Tue, 15 Sep 2026 14:53:00 +0000
Message-ID: <563253.rc4016977041@nixpkgs.nixlore.dev>
In-Reply-To: <563253.rc4016941755@nixpkgs.nixlore.dev>
References: <563253@nixpkgs.nixlore.dev> <563253.rc4016941755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563253#discussion_r4016977041
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpsec/package.nix b/pkgs/by-name/nt/ntpsec/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    bison
> +    m4
> +    pkg-config
> +    python3
> +    python3.pkgs.wrapPython
> +    waf.hook

Hi,

wafHook is in all-packages both are ok ?
`wafHook = waf.hook;`
I think i can keep `waf.hook`

Best Regards
