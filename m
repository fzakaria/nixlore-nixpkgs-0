From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcfly: 0.9.3 -> 0.9.4
Date: Fri, 26 Dec 2025 13:55:06 +0000
Message-ID: <473979.rc2648275219@nixpkgs.nixlore.dev>
In-Reply-To: <473979.patch.e10b1407d2db@nixpkgs.nixlore.dev>
References: <473979@nixpkgs.nixlore.dev> <473979.patch.e10b1407d2db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473979#discussion_r2648275219
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcfly/package.nix b/pkgs/by-name/mc/mcfly/package.nix
> @@ -21,7 +21,7 @@ rustPlatform.buildRustPackage rec {
>      substituteInPlace mcfly.fish --replace '(command which mcfly)'  '${placeholder "out"}/bin/mcfly'

This needs an update
