From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: add meta.identifier.cpeParts to a batch of packages
Date: Mon, 28 Sep 2026 10:57:52 +0000
Message-ID: <567827.rc4121329632@nixpkgs.nixlore.dev>
In-Reply-To: <567827.patch.d1a24711dafb@nixpkgs.nixlore.dev>
References: <567827@nixpkgs.nixlore.dev> <567827.patch.d1a24711dafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567827#discussion_r4121329632
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/activemq/package.nix b/pkgs/by-name/ac/activemq/package.nix
> @@ -7,7 +7,7 @@
>  let
>    version = "6.2.4";

Now that we have `finalAttrs`, we can refer to `finalAttrs.version` everywhere and move this definition into the package expression
