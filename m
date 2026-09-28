From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.9.1 -> 2.10.0
Date: Mon, 28 Sep 2026 15:27:48 +0000
Message-ID: <566932.rc4123990640@nixpkgs.nixlore.dev>
In-Reply-To: <566932.rc4116302905@nixpkgs.nixlore.dev>
References: <566932@nixpkgs.nixlore.dev> <566932.rc4116302905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566932#discussion_r4123990640
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -16,37 +17,45 @@
> [...]
>  
> -  # https://github.com/lklynet/aurral/pull/873
>    postPatch = ''
> -    # Keep automatic ports above Fetch's highest blocked port (10080).
> -    substituteInPlace .tests/helpers/backendTestHarness.js \
> -      --replace-fail '4100 + Math.floor(Math.random() * 1000)' \
> -      '11000 + Math.floor(Math.random() * 1000)'
> +    substituteInPlace backend/services/trackMatching/beetsClient.js \

I can do it as soon as I have some time, I put in my TODO list.
