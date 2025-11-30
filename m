From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.keeper-pam-webrtc-rs: init at 1.1.6
Date: Sun, 30 Nov 2025 05:28:07 +0000
Message-ID: <460390.rc2573384211@nixpkgs.nixlore.dev>
In-Reply-To: <460390.r3520997549@nixpkgs.nixlore.dev>
References: <460390@nixpkgs.nixlore.dev> <460390.r3520997549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460390#discussion_r2573384211
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keeper_pam_webrtc_rs/default.nix b/pkgs/development/python-modules/keeper_pam_webrtc_rs/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  pytest,
> +  pytest-asyncio,
> +  pytest-test-utils,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "keeper_pam_webrtc_rs";

```suggestion
  pname = "keeper-pam-webrtc-rs";
```
