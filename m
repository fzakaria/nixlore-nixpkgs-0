From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: provide default plugins per Maven version to buildMavenPackage
Date: Mon, 22 Jun 2026 12:13:33 +0000
Message-ID: <527061.c4768146046@nixpkgs.nixlore.dev>
In-Reply-To: <527061@nixpkgs.nixlore.dev>
References: <527061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527061#issuecomment-4768146046
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved the two collateral package fixes out of this PR into their own PRs, so this one is focused solely on the Maven default-plugins change:

- opendataloader-pdf: #534204
- jchempaint: #534230

Both packages were already broken on master (their failures are in the `maven-deps` fixed-output derivation, unrelated to this change), so they are bug fixes in their own right. This branch has been force-pushed to contain only the `maven: provide default plugins per Maven version to buildMavenPackage` commit.
