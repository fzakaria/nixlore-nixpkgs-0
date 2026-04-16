From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfrconv: init at 4.6
Date: Thu, 16 Apr 2026 11:32:43 +0000
Message-ID: <510258.rc3092857513@nixpkgs.nixlore.dev>
In-Reply-To: <510258.rc3087444762@nixpkgs.nixlore.dev>
References: <510258@nixpkgs.nixlore.dev> <510258.rc3087444762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510258#discussion_r3092857513
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jf/jfr-converter/package.nix b/pkgs/by-name/jf/jfr-converter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    find .

My bad, left it while debugging package structure

Fixed now
