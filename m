From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins-slave: Pin Java version to 25
Date: Sun, 22 Mar 2026 13:37:28 +0000
Message-ID: <501724.rc2971536834@nixpkgs.nixlore.dev>
In-Reply-To: <501724.rc2969715683@nixpkgs.nixlore.dev>
References: <501724@nixpkgs.nixlore.dev> <501724.rc2969715683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501724#discussion_r2971536834
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/jenkins/slave.nix b/nixos/modules/services/continuous-integration/jenkins/slave.nix
> @@ -54,7 +54,7 @@ in
>          '';
>        };
>  
> -      javaPackage = lib.mkPackageOption pkgs "jdk" { };
> +      javaPackage = lib.mkPackageOption pkgs "jdk25" { };

I'm marking this as resolved since I don't see reason to change anything. Thank you for the suggestion though.
