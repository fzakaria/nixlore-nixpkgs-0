From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: drop openssl_1_1
Date: Tue, 23 Jun 2026 23:39:29 +0000
Message-ID: <531298.rc3463592692@nixpkgs.nixlore.dev>
In-Reply-To: <531298.rc3461226777@nixpkgs.nixlore.dev>
References: <531298@nixpkgs.nixlore.dev> <531298.rc3461226777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531298#discussion_r3463592692
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -88,13 +86,17 @@ let
>      buildPhase = ''
>        runHook preBuild
>  
> +      rm plugin_host-3.3

I added a comment and brought the other plugin host line closer, clarifications are welcome.
