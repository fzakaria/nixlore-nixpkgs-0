From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Fri, 01 May 2026 18:09:24 +0000
Message-ID: <504779.rc3174502044@nixpkgs.nixlore.dev>
In-Reply-To: <504779.patch.b40974291183@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.patch.b40974291183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3174502044
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp-server/package.nix b/pkgs/by-name/he/headlamp-server/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  meta = {
> +    description = "An easy-to-use and extensible Kubernetes web UI";
> +    homepage = "https://headlamp.dev";
> +    changelog = "https://github.com/kubernetes-sigs/headlamp/releases/tag/v${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ dylanmtaylor ];
> +    mainProgram = "headlamp-server";
> +    platforms = lib.platforms.linux;

This probably builds fine on darwin (and many other platforms too). Perhaps we can omit this field
