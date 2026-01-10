From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apprise: add support for macOS desktop notifications
Date: Sat, 10 Jan 2026 17:18:52 +0000
Message-ID: <478344.rc2678831059@nixpkgs.nixlore.dev>
In-Reply-To: <478344.rc2678805226@nixpkgs.nixlore.dev>
References: <478344@nixpkgs.nixlore.dev> <478344.rc2678805226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478344#discussion_r2678831059
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apprise/default.nix b/pkgs/development/python-modules/apprise/default.nix
> @@ -46,6 +53,9 @@ buildPythonPackage rec {
>      pyyaml
>      requests
>      requests-oauthlib
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    terminal-notifier

Ah, thanks for the tip! :)
