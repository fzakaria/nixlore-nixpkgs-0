From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 9.3.5 -> 10.0.0, nixos/kmscon: RFC42 treatment
Date: Sat, 16 May 2026 09:18:22 +0000
Message-ID: <520693.rc3252572270@nixpkgs.nixlore.dev>
In-Reply-To: <520693.patch.9b9e0a021a03@nixpkgs.nixlore.dev>
References: <520693@nixpkgs.nixlore.dev> <520693.patch.9b9e0a021a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520693#discussion_r3252572270
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -162,6 +163,51 @@ in
>  
>      systemd.suppressedSystemUnits = [ "getty@.service" ];
>  
> +    security.pam.services.kmscon = {

Use absolute paths for `modulePath`, see https://github.com/NixOS/nixpkgs/commit/e778520f714aac4f2fee751a6f8ab83f1d777c38
