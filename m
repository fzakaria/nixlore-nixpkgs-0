From: "hjsmarais" <hjsmarais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kairpods: init at 0.2.0
Date: Tue, 21 Oct 2025 06:12:54 +0000
Message-ID: <453160.rc2446821414@nixpkgs.nixlore.dev>
In-Reply-To: <453160.rc2445576064@nixpkgs.nixlore.dev>
References: <453160@nixpkgs.nixlore.dev> <453160.rc2445576064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453160#discussion_r2446821414
X-GitHub-Login: hjsmarais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kairpods/package.nix b/pkgs/by-name/ka/kairpods/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +    mkdir -p $out/lib/systemd/user
> +    substitute systemd/user/kairpodsd.service \
> +              $out/lib/systemd/user/kairpodsd.service \
> +              --replace-fail /usr/bin/kairpodsd $out/bin/kairpodsd
> +
> +    runHook postInstall
> +  '';

Fixed by 2ac6fb143bdc697865582bea2b973db017971f7b
