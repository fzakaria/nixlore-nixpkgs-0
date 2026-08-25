From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyopenjtalk-plus: init at 0.4.1.post9, enable japanese support on piper-tts
Date: Tue, 25 Aug 2026 15:20:45 +0000
Message-ID: <556403.rc3854491059@nixpkgs.nixlore.dev>
In-Reply-To: <556403.patch.1a619535dd7f@nixpkgs.nixlore.dev>
References: <556403@nixpkgs.nixlore.dev> <556403.patch.1a619535dd7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556403#discussion_r3854491059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piper-tts/package.nix b/pkgs/by-name/pi/piper-tts/package.nix
> @@ -83,7 +84,8 @@ python3Packages.buildPythonApplication rec {
>      ]
>      ++ lib.optionals withTrain optional-dependencies.train
>      ++ lib.optionals withHTTP optional-dependencies.http
> -    ++ lib.optionals withAlignment optional-dependencies.alignment;
> +    ++ lib.optionals withAlignment optional-dependencies.alignment
> +    ++ lib.optionals withJapanese optional-dependencies.ja;

Please sort this alphabetically
