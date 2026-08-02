From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2026.3 -> 1.2026.6, build from source
Date: Sun, 02 Aug 2026 17:14:03 +0000
Message-ID: <534611.rc3699839302@nixpkgs.nixlore.dev>
In-Reply-To: <534611.rc3699709241@nixpkgs.nixlore.dev>
References: <534611@nixpkgs.nixlore.dev> <534611.rc3699709241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534611#discussion_r3699839302
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plantuml/package.nix b/pkgs/by-name/pl/plantuml/package.nix

This retrieves pre-compiled gradle dependencies (jars), similar to all the other derivations using gradle for builds. Gradle is also the reason why we have ot add a lockfile to nixpkgs.
