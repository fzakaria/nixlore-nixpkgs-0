From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] khal: 0.13.0 -> 0.14.0
Date: Tue, 24 Mar 2026 20:51:40 +0000
Message-ID: <503114.rc2984199705@nixpkgs.nixlore.dev>
In-Reply-To: <503114.patch.7188cd2a6b9b@nixpkgs.nixlore.dev>
References: <503114@nixpkgs.nixlore.dev> <503114.patch.7188cd2a6b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503114#discussion_r2984199705
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxfeed-lsaffre/default.nix b/pkgs/development/python-modules/sphinxfeed-lsaffre/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pythonImportsCheck = [
> +    "sphinxfeed"
> +  ];
> +
> +  meta = {
> +    description = "Automatically generates an RSS feed when a build is run";
> +    homepage = "https://github.com/lsaffre/sphinxfeed";
> +    changelog = "https://github.com/lsaffre/sphinxfeed/blob/${finalAttrs.src.rev}/CHANGELOG.rst";

```suggestion
    changelog = "https://github.com/lsaffre/sphinxfeed/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
```
