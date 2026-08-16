From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scalafmt: rework update script, misc cleanups
Date: Sun, 16 Aug 2026 07:55:44 +0000
Message-ID: <552790.rc3791275622@nixpkgs.nixlore.dev>
In-Reply-To: <552790.patch.5dbda948933b@nixpkgs.nixlore.dev>
References: <552790@nixpkgs.nixlore.dev> <552790.patch.5dbda948933b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552790#discussion_r3791275622
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalafmt/package.nix b/pkgs/by-name/sc/scalafmt/package.nix
> @@ -53,16 +55,27 @@ stdenv.mkDerivation {
>      runHook postInstallCheck
>    '';

This is redundant with the inclusion of https://github.com/NixOS/nixpkgs/pull/552790/changes#diff-5644dc5f2c793ef2e4ac5466a893fa91aa53c604b44b20dc5290cd78a4e7183eR64 ? Then we could remove that
