From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 9.3.5 -> 10.0.0, nixos/kmscon: RFC42 treatment
Date: Sun, 17 May 2026 11:56:47 +0000
Message-ID: <520693.rc3254579973@nixpkgs.nixlore.dev>
In-Reply-To: <520693.rc3252572270@nixpkgs.nixlore.dev>
References: <520693@nixpkgs.nixlore.dev> <520693.rc3252572270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520693#discussion_r3254579973
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -162,6 +163,51 @@ in
>  
>      systemd.suppressedSystemUnits = [ "getty@.service" ];
>  
> +    security.pam.services.kmscon = {

Done
