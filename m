From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix superfluous use of pname
Date: Mon, 15 Sep 2025 22:02:42 +0000
Message-ID: <441345.rc2350219890@nixpkgs.nixlore.dev>
In-Reply-To: <441345.patch.693d7a42d39c@nixpkgs.nixlore.dev>
References: <441345@nixpkgs.nixlore.dev> <441345.patch.693d7a42d39c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441345#discussion_r2350219890
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/libutp/default.nix b/pkgs/applications/networking/p2p/libutp/default.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      # Use transmission fork from post-3.3-transmission branch
>      owner = "transmission";
> -    repo = pname;

I think this allows to remove the `rec` above
