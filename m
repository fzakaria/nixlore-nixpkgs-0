From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ap-visual-sorting: init at 1.0.0
Date: Wed, 12 Aug 2026 16:34:41 +0000
Message-ID: <521973.rc3768364922@nixpkgs.nixlore.dev>
In-Reply-To: <521973.patch.94eb253a2c57@nixpkgs.nixlore.dev>
References: <521973@nixpkgs.nixlore.dev> <521973.patch.94eb253a2c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521973#discussion_r3768364922
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/ap-visual-sorting/package.nix b/pkgs/by-name/ap/ap-visual-sorting/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Visualize sorting algorithms written in C";
> +    homepage = "https://github.com/cedric-star/ap-visual-sorting";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

Add yourself to maintainers.
