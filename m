From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python2Packages.buildPytonPackage: restructure with lib.extendMkDerivation
Date: Thu, 30 Apr 2026 03:04:51 +0000
Message-ID: <481423.c4349409238@nixpkgs.nixlore.dev>
In-Reply-To: <481423@nixpkgs.nixlore.dev>
References: <481423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481423#issuecomment-4349409238
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't we drop `python2Packages.buildPythonPackage` instead?

The goal here is to unblock backporting fixpoint-args support to 25.11 (#476950). Dropping `python2Packages.buildPythonPackage` on 25.11 is not an option (or even on 26.05, this late into the release).

There are separate efforts in that direction (tracked by #479927). Maybe during the 26.11 cycle we'll be able to properly deprecate and/or drop `python2Packages.buildPythonPackage`.
