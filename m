From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.4.6 -> 1.4.7
Date: Fri, 05 Dec 2025 14:14:09 +0000
Message-ID: <467744.c3617094466@nixpkgs.nixlore.dev>
In-Reply-To: <467744@nixpkgs.nixlore.dev>
References: <467744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467744#issuecomment-3617094466
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good.

Hydra tested the patch on top of unstable through the package and vm tests.

I copied the patch on top of 25.11 and deployed.  Everything seems fine.  I'll mark this PR for backporting.

Nheko did start using 100% CPU after the upgrade, but given that Element and Neochat don't have this problem, I'm inclined to say something's wrong with nheko in 25.11.
