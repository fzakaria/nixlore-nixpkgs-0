From: "jobs62" <jobs62@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 5.2.0, maintainers: add different-error
Date: Tue, 09 Jun 2026 16:06:23 +0000
Message-ID: <477174.rc3382118938@nixpkgs.nixlore.dev>
In-Reply-To: <477174.patch.5f7c34bb8547@nixpkgs.nixlore.dev>
References: <477174@nixpkgs.nixlore.dev> <477174.patch.5f7c34bb8547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477174#discussion_r3382118938
X-GitHub-Login: jobs62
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

nordvpn 5.0.0 nft instead of iptable
