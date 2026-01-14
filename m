From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document systemd-nspawn test containers
Date: Wed, 14 Jan 2026 16:14:40 +0000
Message-ID: <479968.rc2691114750@nixpkgs.nixlore.dev>
In-Reply-To: <479968.patch.4e91a4a0f3cf@nixpkgs.nixlore.dev>
References: <479968@nixpkgs.nixlore.dev> <479968.patch.4e91a4a0f3cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479968#discussion_r2691114750
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
> @@ -2047,8 +2093,8 @@
>    "test-opt-enableOCR": [
>      "index.html#test-opt-enableOCR"
>    ],
> -  "test-opt-extraBaseModules": [
> -    "index.html#test-opt-extraBaseModules"
> +  "test-opt-extraBaseNodeModules": [
> +    "index.html#test-opt-extraBaseNodeModules"

This should instead be:
```
  "test-opt-extraBaseNodeModules": [
    "index.html#test-opt-extraBaseNodeModules",
    "index.html#test-opt-extraBaseModules"
```
similar to what you did with `sec-nixos-test-machines-config`
