From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] [Backport release-25.11] python3Packages.langchain*: security fix and updates; python3Packages.{uuid-utils,pymongo-search-utils}: init
Date: Sat, 03 Jan 2026 15:01:44 +0000
Message-ID: <475972.c3707112545@nixpkgs.nixlore.dev>
In-Reply-To: <475972@nixpkgs.nixlore.dev>
References: <475972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475972#issuecomment-3707112545
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a fix for you that you could really have written yourself: https://github.com/NixOS/nixpkgs/pull/476616
It introduces `overrideAttrs` but that's up to you to remove.
