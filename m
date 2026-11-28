From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssuika: init at 0-unstable-2026-06-30
Date: Sat, 28 Nov 2026 15:26:02 +0000
Message-ID: <567647.rc4727660747@nixpkgs.nixlore.dev>
In-Reply-To: <567647.rc4724270416@nixpkgs.nixlore.dev>
References: <567647@nixpkgs.nixlore.dev> <567647.rc4724270416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567647#discussion_r4727660747
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssuika/package.nix b/pkgs/by-name/ss/ssuika/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    mkdir -p $out $out/{bin,share/ssuika}
> +    cp -r bin/ssuika $out/bin
> +    cp -r assets $out/share/ssuika
> +
> +    runHook postInstall
> +  '';
> +
> +  strictDeps = true;

See https://github.com/NixOS/nixpkgs/actions/runs/46158491880/job/141020397140?pr=567647#step:5:201.
