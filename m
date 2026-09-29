From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] matrix-tuwunel: 1.9.1 -> 1.9.3
Date: Tue, 29 Sep 2026 06:54:23 +0000
Message-ID: <567195.c5885236271@nixpkgs.nixlore.dev>
In-Reply-To: <567195@nixpkgs.nixlore.dev>
References: <567195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567195#issuecomment-5885236271
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume that's a failure on one of the two darwin builds.  I have never tested darwin myself.

Looking at [hydra](https://hydra.nixos.org/jobset/nixos/release-26.05#tabs-jobs), it does not seem to be new:

https://github.com/user-attachments/assets/bba28f73-b43c-49d7-81f4-bb73afd8f376

I should probably restrict the build to just linux because I don't believe anyone will try to run tuwunel on a MacOS server.
