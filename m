From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rPackages: strip dynamic libraries"
Date: Fri, 07 Aug 2026 08:50:57 +0000
Message-ID: <549997.c5214936261@nixpkgs.nixlore.dev>
In-Reply-To: <549997@nixpkgs.nixlore.dev>
References: <549997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549997#issuecomment-5214936261
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let’s just check the tree properly this time.On 7 Aug 2026, at 5:58 pm, Antoine du Hamel ***@***.***> wrote:﻿
@aduh95 commented on this pull request.



In pkgs/development/r-modules/generic-builder.nix:
> -    __structuredAttrs = true;
-    outputChecks.out.disallowedReferences = [
-      stdenv.cc
-      stdenv.cc.cc
-    ];

Wouldn't it make more sense to remove just those lines? The rest doesn't seem problematic

—Reply to this email directly, view it on GitHub, or unsubscribe.Triage notifications, keep track of coding agent tasks and review pull requests on the go with GitHub Mobile for iOS and Android. Download it today!
You are receiving this because you modified the open/close state.Message ID: ***@***.***>
