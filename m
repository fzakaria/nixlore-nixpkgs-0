From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uradvd: init at 0-unstable-2025-08-16
Date: Thu, 11 Sep 2025 12:25:47 +0000
Message-ID: <441481.rc2340587132@nixpkgs.nixlore.dev>
In-Reply-To: <441481.rc2340558682@nixpkgs.nixlore.dev>
References: <441481@nixpkgs.nixlore.dev> <441481.rc2340558682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441481#discussion_r2340587132
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    install -m755 uradvd "$out/bin"
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tiny IPv6 Router Advertisement Daemon";
> +    homepage = "https://github.com/freifunk-gluon/uradvd";
> +    license = licenses.bsd2;

resolved in 1f0a9136a1d5f1c7f61557704c7a42c8f664b6d5
