From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Fri, 17 Apr 2026 00:35:11 +0000
Message-ID: <504779.rc3097237596@nixpkgs.nixlore.dev>
In-Reply-To: <504779.rc3097225742@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.rc3097225742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3097237596
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -0,0 +1,223 @@
> [...]
> +    Object.defineProperty(process, 'resourcesPath', {
> +      get: () => resourcesPath,
> +      configurable: false,
> +    });
> +    app.setVersion('${version}');
> +    app.setName('Headlamp');
> +    require('./build/main.js');
> +    ENTRY

Nix's multi-line strings strip leading whitespace before bash sees it. The build succeeds just fine.
