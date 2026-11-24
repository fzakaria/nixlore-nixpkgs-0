From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omawrite: init at 0.7.8
Date: Tue, 24 Nov 2026 21:39:16 +0000
Message-ID: <587624.rc4686914106@nixpkgs.nixlore.dev>
In-Reply-To: <587624.patch.bc18d8554971@nixpkgs.nixlore.dev>
References: <587624@nixpkgs.nixlore.dev> <587624.patch.bc18d8554971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587624#discussion_r4686914106
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omawrite/package.nix b/pkgs/by-name/om/omawrite/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Distraction-free Markdown writing app built with Qt Quick";
> +    homepage = "https://github.com/omacom/omawrite";

missing changelog
