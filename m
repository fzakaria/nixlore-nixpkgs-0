From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpsec: init at 1.2.5
Date: Tue, 15 Sep 2026 15:09:50 +0000
Message-ID: <563253.rc4017147282@nixpkgs.nixlore.dev>
In-Reply-To: <563253.rc4016941755@nixpkgs.nixlore.dev>
References: <563253@nixpkgs.nixlore.dev> <563253.rc4016941755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563253#discussion_r4017147282
X-GitHub-Login: stepbrobd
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

yes but when i search for other occurrences of waf.hook, there's none except for the alias deceleration
