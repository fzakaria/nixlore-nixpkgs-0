From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] openssh: 10.0p2 -> 10.1p1
Date: Mon, 06 Oct 2025 21:34:48 +0000
Message-ID: <449083.rc2408695148@nixpkgs.nixlore.dev>
In-Reply-To: <449083.patch.70b131870270@nixpkgs.nixlore.dev>
References: <449083@nixpkgs.nixlore.dev> <449083.patch.70b131870270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449083#discussion_r2408695148
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -25,11 +25,11 @@ in
>  {
>    openssh = common rec {
>      pname = "openssh";
> -    version = "10.0p2";
> +    version = "10.1p1";

~~You can delete the special casing using urlVersion above. This was a hack because 10.0p1 was actually 10.0p2. Not a blocker though.~~ Scratch that, gssapi still needs it even if hpn has been updated. So not possible for now.
