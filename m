From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windscribe: init at 2.24.13
Date: Thu, 10 Sep 2026 21:43:38 +0000
Message-ID: <560735.rc3983763659@nixpkgs.nixlore.dev>
In-Reply-To: <560735.rc3981268032@nixpkgs.nixlore.dev>
References: <560735@nixpkgs.nixlore.dev> <560735.rc3981268032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560735#discussion_r3983763659
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windscribe/package.nix b/pkgs/by-name/wi/windscribe/package.nix
> @@ -0,0 +1,433 @@
> [...]
> +  advobfuscatorSrc = fetchFromGitHub {
> +    owner = "andrivet";
> +    repo = "ADVobfuscator";
> +    rev = "1852a0eb75b03ab3139af7f938dfb617c292c600";
> +    hash = "sha256-qleFYWPmCYHHtBO3Op3e8T6fxmC/3KwpatcQ8keiiz8=";
> +  };
> +
> +  # 5. wsnet Library

wsnet is just the app backend. I don't think making a separate package would be useful. Ctrl-D and others on the other hand are in fact useful. Will do. What do you think about the patched protocols? I believe they could be useful outside of Windscribe too.
