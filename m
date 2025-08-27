From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.solaredge-local: init at 0.2.3
Date: Wed, 27 Aug 2025 04:27:23 +0000
Message-ID: <437379.rc2302803229@nixpkgs.nixlore.dev>
In-Reply-To: <437379.patch.0bf8e76a206f@nixpkgs.nixlore.dev>
References: <437379@nixpkgs.nixlore.dev> <437379.patch.0bf8e76a206f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437379#discussion_r2302803229
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uplink/default.nix b/pkgs/development/python-modules/uplink/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pytest-asyncio
> +    pytest-twisted
> +  ]
> +  ++ lib.flatten (lib.attrValues optional-dependencies);
> +
> +  pythonImportsCheck = [ "uplink" ];
> +
> +  meta = {

```suggestion
  meta = {
    changelog = "https://github.com/prkumar/uplink/releases/tag/${src.tag}";
```
