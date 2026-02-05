From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dub-to-nix: set pname, version=0.0.1
Date: Thu, 05 Feb 2026 21:18:31 +0000
Message-ID: <487342.rc2771201617@nixpkgs.nixlore.dev>
In-Reply-To: <487342.patch.4a57974db809@nixpkgs.nixlore.dev>
References: <487342@nixpkgs.nixlore.dev> <487342.patch.4a57974db809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487342#discussion_r2771201617
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/dub-to-nix/default.nix b/pkgs/build-support/dlang/dub-to-nix/default.nix
> @@ -15,6 +15,8 @@ let
>  in
>  runCommand "dub-to-nix"
>    {
> +    pname = "dub-to-nix";
> +    version = "0.0.1";

For nixpkgs internal packages we started using `lib.trivial.version` as version.


```suggestion
    version = lib.trivial.version;
```
