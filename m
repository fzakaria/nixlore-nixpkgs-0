From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] firefly-iii: 6.4.6 -> 6.4.8
Date: Tue, 18 Nov 2025 19:06:27 +0000
Message-ID: <462938.c3549158293@nixpkgs.nixlore.dev>
In-Reply-To: <462938@nixpkgs.nixlore.dev>
References: <462938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462938#issuecomment-3549158293
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify: This is only wrong because we currently only branched off the staging branch, but not the release branch. Aka everything that goes into master, will still go into 25.11 right now. Everything that goes into staging, needs to be backported to staging-25.11 to do so. Very soon we will branch-off the release branch as well and *then* you need to backport to 25.11 as well :)
