From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickemu: 4.9.7 -> 4.9.7-unstable-2025-12-10
Date: Mon, 29 Dec 2025 20:14:20 +0000
Message-ID: <470750.rc2651696926@nixpkgs.nixlore.dev>
In-Reply-To: <470750.rc2643273172@nixpkgs.nixlore.dev>
References: <470750@nixpkgs.nixlore.dev> <470750.rc2643273172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470750#discussion_r2651696926
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix

what is the preferred approach here? In the quickemu shell script, the version is set to: `readonly VERSION="4.9.8"`.
Shall I change the test so that it shall expect 4.9.8 or make a patch that rewrites the VERSION inside the quickemu script to 4.9.7-unstable...?
