From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document systemd-nspawn test containers
Date: Thu, 15 Jan 2026 16:14:36 +0000
Message-ID: <479968.rc2695051268@nixpkgs.nixlore.dev>
In-Reply-To: <479968.rc2691114750@nixpkgs.nixlore.dev>
References: <479968@nixpkgs.nixlore.dev> <479968.rc2691114750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479968#discussion_r2695051268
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

> this will redirect links to the option `extraBaseNodeModules` to the docs for the option `extraBaseModules`.

The reverse.



> However, the option has not just been renamed, but there are actually two distinct options

Ah. I thought you were deleting this entry, but it exists elsewhere in the diff. Pardon my review then.
