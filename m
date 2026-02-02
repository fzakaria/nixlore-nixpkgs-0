From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Mon, 02 Feb 2026 09:43:59 +0000
Message-ID: <458083.rc2753445612@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2753415791@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2753415791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2753445612
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix

> And since this attribute is the only one left that the `rec` of `maven.buildMavenPackage` is needed for, it can be moved to the above `let in` too.

Here I meant the `version` attribute.
