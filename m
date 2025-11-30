From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.keeper-pam-webrtc-rs: init at 1.1.6
Date: Sun, 30 Nov 2025 05:28:18 +0000
Message-ID: <460390.rc2573385037@nixpkgs.nixlore.dev>
In-Reply-To: <460390.patch.9bfc338caec1@nixpkgs.nixlore.dev>
References: <460390@nixpkgs.nixlore.dev> <460390.patch.9bfc338caec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460390#discussion_r2573385037
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7950,6 +7950,12 @@ self: super: with self; {
>  
>    keepalive = callPackage ../development/python-modules/keepalive { };
>  
> +  keeper_pam_webrtc_rs = callPackage ../development/python-modules/keeper_pam_webrtc_rs { };

```suggestion
  keeper-pam-webrtc-rs = callPackage ../development/python-modules/keeper_pam_webrtc_rs { };
```
