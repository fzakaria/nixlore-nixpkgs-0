From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: fix changelog url
Date: Sun, 15 Mar 2026 07:41:52 +0000
Message-ID: <500001.rc2936396854@nixpkgs.nixlore.dev>
In-Reply-To: <500001.patch.6ecdf9c5334c@nixpkgs.nixlore.dev>
References: <500001@nixpkgs.nixlore.dev> <500001.patch.6ecdf9c5334c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500001#discussion_r2936396854
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
> @@ -130,7 +130,7 @@ buildPythonPackage rec {
>    meta = {
>      homepage = "https://xon.sh/";
>      description = "Python-ish, BASHwards-compatible shell";
> -    changelog = "https://github.com/xonsh/xonsh/raw/main/CHANGELOG.rst";
> +    changelog = "https://github.com/xonsh/xonsh/blob/main/CHANGELOG.md";

It should be this instead:

```suggestion
    changelog = "https://github.com/xonsh/xonsh/blob/${version}/CHANGELOG.md";
```
