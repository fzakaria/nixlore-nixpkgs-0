From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pluginval: init at 1.0.4
Date: Sat, 13 Sep 2025 13:23:20 +0000
Message-ID: <442616.rc2346624336@nixpkgs.nixlore.dev>
In-Reply-To: <442616.rc2346585482@nixpkgs.nixlore.dev>
References: <442616@nixpkgs.nixlore.dev> <442616.rc2346585482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442616#discussion_r2346624336
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/pluginval/package.nix b/pkgs/by-name/pl/pluginval/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    libepoxy
> +    libXtst
> +    sqlite
> +    ladspaH
> +  ];
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Debug"
> +  ];

Thanks for the review, I'm working through it as we speak.
I'm building the debug version, because that is [what the README says](https://github.com/Tracktion/pluginval?tab=readme-ov-file#installation).
I have almost no experience with debugging, but I kinda assumed that because this is a program used for debugging, you need the debug symbols.
Maybe that makes no sense at all...
