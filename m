From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.devpi-{server,ldap,common,client}: fixes
Date: Sat, 28 Feb 2026 13:41:47 +0000
Message-ID: <494912.rc2867482252@nixpkgs.nixlore.dev>
In-Reply-To: <494912.patch.42977ec89201@nixpkgs.nixlore.dev>
References: <494912@nixpkgs.nixlore.dev> <494912.patch.42977ec89201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494912#discussion_r2867482252
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devpi-server/default.nix b/pkgs/development/python-modules/devpi-server/default.nix
> @@ -31,7 +32,7 @@
>    nixosTests,

For consistency, you might want to do your re-ordering and grouping (dependencies, build-inputs, nix scaffolding, ...) plus corresponding comments here, too, and maybe remove `setuptools-changelog-shortener`, as well. But LGTM anyway.
