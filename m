From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] [Backport release-25.11] python3Packages.langchain*: security fix and updates; python3Packages.{uuid-utils,pymongo-search-utils}: init
Date: Sat, 03 Jan 2026 14:46:02 +0000
Message-ID: <475972.c3707100385@nixpkgs.nixlore.dev>
In-Reply-To: <475972@nixpkgs.nixlore.dev>
References: <475972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475972#issuecomment-3707100385
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This backport, which fixes a critical security issue, was approved for backport by a security team member in [#474189 (comment)](https://github.com/NixOS/nixpkgs/pull/474189#issuecomment-3696615613) despite containing a breaking change.

This is a gross misrepresentation of what they said. Requiring a backport doesn't mean the backport is allowed to break things.
