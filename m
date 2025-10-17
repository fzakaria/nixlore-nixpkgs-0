From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.random-user-agent: remove
Date: Fri, 17 Oct 2025 19:57:51 +0000
Message-ID: <452990.rc2441090590@nixpkgs.nixlore.dev>
In-Reply-To: <452990.patch.de4de850ee4d@nixpkgs.nixlore.dev>
References: <452990@nixpkgs.nixlore.dev> <452990.patch.de4de850ee4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452990#discussion_r2441090590
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conkeyscan/package.nix b/pkgs/by-name/co/conkeyscan/package.nix
> @@ -26,14 +27,22 @@ python.pkgs.buildPythonApplication rec {
> [...]
>      tag = "v${version}";
>      hash = "sha256-xYCms+Su7FmaG7KVHZpzfD/wx9Gepz11t8dEK/YDfvI=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "replace-random-user-agent-with-fake-useragent.patch";
> +      url = "https://github.com/nagapraneethk/conkeyscan/commit/f6cf61c.patch";

```suggestion
      url = "https://github.com/nagapraneethk/conkeyscan/commit/f6cf61cc42fcc07930a06891b6c4a2653bfbf47f.patch";
```
