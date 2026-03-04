From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy-cli: init at version 1.68.0
Date: Wed, 04 Mar 2026 02:27:56 +0000
Message-ID: <496404.rc2881460255@nixpkgs.nixlore.dev>
In-Reply-To: <496404.rc2881428647@nixpkgs.nixlore.dev>
References: <496404@nixpkgs.nixlore.dev> <496404.rc2881428647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496404#discussion_r2881460255
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix

For ref, `jdk` + `jre` still point to Java 21 and `gradle` to Gradle 8 because Java 25 support in Nixpkgs is still a WIP.

https://github.com/NixOS/nixpkgs/issues/430389

Once that's done, Nixpkgs should default to Java 25 + Gradle 9 for these major-version-less aliases.
