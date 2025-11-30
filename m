From: "gesperon" <gesperon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.keeper-pam-webrtc-rs: init at 1.1.6
Date: Sun, 30 Nov 2025 15:37:40 +0000
Message-ID: <460390.rc2573963045@nixpkgs.nixlore.dev>
In-Reply-To: <460390.rc2573399517@nixpkgs.nixlore.dev>
References: <460390@nixpkgs.nixlore.dev> <460390.rc2573399517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460390#discussion_r2573963045
X-GitHub-Login: gesperon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix b/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  '';
> +
> +  doCheck = true;
> +  pythonImportsCheck = [ "keeper_pam_webrtc_rs" ];
> +
> +  meta = {
> +    description = "Keeper PAM WebRTC for Python";
> +    homepage = "https://pypi.org/project/keeper-pam-webrtc-rs";

That is the closest I can find to the source code, or documentation about pam-webrtc-rs.
