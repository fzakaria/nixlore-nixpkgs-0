From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.keeper-pam-webrtc-rs: init at 1.1.6
Date: Sun, 30 Nov 2025 17:41:41 +0000
Message-ID: <460390.rc2574336267@nixpkgs.nixlore.dev>
In-Reply-To: <460390.patch.9bfc338caec1@nixpkgs.nixlore.dev>
References: <460390@nixpkgs.nixlore.dev> <460390.patch.9bfc338caec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460390#discussion_r2574336267
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix b/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    cd tests
> +  '';
> +
> +  doCheck = true;
> +  pythonImportsCheck = [ "keeper_pam_webrtc_rs" ];
> +
> +  meta = {
> +    description = "A secure, stable, and high-performance Tube API for Python, providing WebRTC-based secure tunneling with enterprise-grade security and reliability optimizations.";

No leading article, no period
