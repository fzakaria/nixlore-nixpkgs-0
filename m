From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nexusmods-app: 0.14.3 -> 0.15.2
Date: Fri, 15 Aug 2025 20:49:34 +0000
Message-ID: <433654.rc2279864623@nixpkgs.nixlore.dev>
In-Reply-To: <433654.patch.9f7f36ff4e56@nixpkgs.nixlore.dev>
References: <433654@nixpkgs.nixlore.dev> <433654.patch.9f7f36ff4e56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433654#discussion_r2279864623
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/vendored/games.json b/pkgs/by-name/ne/nexusmods-app/vendored/games.json

@Sewer56 is it acceptable for us to vendor a subset of `games.json` like this?

I assume, at some point while running, the "initial" cached version of `games.json` that comes bundled with the package will be replaced by a fresher copy that includes all games.

The alternative is to not vendor anything and/or find a way to _only_ use this vendored file for the test suite and exclude it from the final build.

I like the _idea_ of vendoring a subset of the file, because doing so allows us to run more of your test suite.
