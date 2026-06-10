From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 5.2.0, maintainers: add different-error
Date: Wed, 10 Jun 2026 10:58:00 +0000
Message-ID: <477174.rc3387675900@nixpkgs.nixlore.dev>
In-Reply-To: <477174.rc3382118938@nixpkgs.nixlore.dev>
References: <477174@nixpkgs.nixlore.dev> <477174.rc3382118938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477174#discussion_r3387675900
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
> @@ -0,0 +1,151 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/nordvpnd --prefix PATH : ${
> +      lib.makeBinPath [
> +        e2fsprogs
> +        iproute2
> +        iptables

[c63f18e](https://github.com/NixOS/nixpkgs/pull/477174/commits/c63f18ea3de25a33a0aafb4680439901e3fbebfa) would include nftables, ty!!

nordvpnd output:
https://github.com/user-attachments/assets/3c688d3b-933e-4734-8d54-16b6dcc648f8
