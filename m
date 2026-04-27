From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Mon, 27 Apr 2026 21:36:08 +0000
Message-ID: <503858.rc3150320349@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc3000353915@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc3000353915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3150320349
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/utils/genSecretsReplacement.nix b/nixos/tests/utils/genSecretsReplacement.nix
> @@ -0,0 +1,95 @@
> [...]
> +            else if isString v then
> +              ''"${v}"''
> +            else if true == v then
> +              "true"
> +            else if false == v then
> +              "false"
> +            else
> +              throw "unsupported type ${typeOf v}: ${(lib.generators.toPretty { }) v}";

This is done now.
