From: "flumf" <flumf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: add `shouldCheck` escape hatch to mkPackage
Date: Mon, 22 Jun 2026 00:04:07 +0000
Message-ID: <534016.c4763707518@nixpkgs.nixlore.dev>
In-Reply-To: <534016@nixpkgs.nixlore.dev>
References: <534016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534016#issuecomment-4763707518
X-GitHub-Login: flumf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a target nixpkgs is supporting (with additional changes planned for a future PR). If switching to `doChecks = !stdenv.targetPlatform.isOpenBSD` is preferred, that's not an issue.

An aside, is there a place to discuss larger changes to the LLVM parts of nixpkgs, before I submit the follow up PR introducing the OpenBSD-specific compiler patches? It'll require a new splice, and I'm not sure what the ideal way to handle such a thing is.
