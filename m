From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apprise: add support for macOS desktop notifications
Date: Sat, 10 Jan 2026 16:36:53 +0000
Message-ID: <478344.rc2678805226@nixpkgs.nixlore.dev>
In-Reply-To: <478344.patch.3e991220051d@nixpkgs.nixlore.dev>
References: <478344@nixpkgs.nixlore.dev> <478344.patch.3e991220051d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478344#discussion_r2678805226
X-GitHub-Login: Aleksanaa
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

```suggestion
```

It's not needed as you have set absolute path. And this "dependencies" corresponds to pyproject's, which is only related to python modules.
