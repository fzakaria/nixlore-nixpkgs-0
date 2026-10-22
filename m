From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changedetection-io: 0.53.6 -> 0.60.8
Date: Thu, 22 Oct 2026 18:31:51 +0000
Message-ID: <569349.rc4352067975@nixpkgs.nixlore.dev>
In-Reply-To: <569349.patch.60af6940bb59@nixpkgs.nixlore.dev>
References: <569349@nixpkgs.nixlore.dev> <569349.patch.60af6940bb59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569349#discussion_r4352067975
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
> @@ -82,22 +107,41 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  pythonImportsCheck = [
> +    "changedetectionio"
> +    "changedetectionio.flask_app"
> +    "changedetectionio.model.LLMSettings"
> +  ];
> +
> +  passthru = {
> +    updateScript = gitUpdater { };

The default `nix-update-script` should be fine.
```suggestion
```
