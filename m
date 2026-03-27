From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: fix build by relaxing wand dependency
Date: Fri, 27 Mar 2026 14:59:15 +0000
Message-ID: <503253.r4021732719@nixpkgs.nixlore.dev>
In-Reply-To: <503253@nixpkgs.nixlore.dev>
References: <503253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503253#pullrequestreview-4021732719
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you _tried_ adding `wand` to `pythonRelaxDeps`? That seems to build locally, and is the recommended solution for these requirement issues.

EDIT: I know there was a conversation about pinning/unpinning the version. It's the recommended solution to this issue in Nixpkgs. _If_ we run into an issue due to `calibre-web` expecting the behaviour from a pre-`0.7.0` version, then we fix it. Probably by sending a PR upstream to update their dependencies (and fix breaking changes), because 0.4.4 is from 2016...
