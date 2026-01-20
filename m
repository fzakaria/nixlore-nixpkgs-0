From: "aaronchall" <aaronchall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchsmb: init
Date: Tue, 20 Jan 2026 04:17:21 +0000
Message-ID: <440612.rc2706697416@nixpkgs.nixlore.dev>
In-Reply-To: <440612.patch.3449acf6fad3@nixpkgs.nixlore.dev>
References: <440612@nixpkgs.nixlore.dev> <440612.patch.3449acf6fad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440612#discussion_r2706697416
X-GitHub-Login: aaronchall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsmb/default.nix b/pkgs/build-support/fetchsmb/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +        "${varBase}USERNAME"
> +        "${varBase}PASSWORD"
> +      ];
> +    };
> +
> +    fetcherArgs = {
> +      url = baseUrl;
> +      curlOpts = "-w ${workgroup}";

-w means to write to standard out. How does workgroup come into play here? do we need --ntlm?
