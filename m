From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] npins: 0.4.1 -> 0.5.0
Date: Tue, 07 Jul 2026 13:09:00 +0000
Message-ID: <538719.c4904148096@nixpkgs.nixlore.dev>
In-Reply-To: <538719@nixpkgs.nixlore.dev>
References: <538719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538719#issuecomment-4904148096
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Ah_, that's a little bit more of a issue. You'd need to pick a version of the `./npins` folder before the upgrade to fix  that, but it should still pretty doable. Getting npins from `nixpkgs-unstable` outside of the project and then `npins add channel --name nixpkgs nixpkgs-unstable` with it to swap over to unstable could also work if you aren't particularly picky about your nixpkgs (in which cause you could have a second nixpkgs for unstable, though that's a little messier).

I know that compatibility issues are annoying but stable releases having breaking changes in the middle of their lifecycle is just not ideal for other users who will be made to upgrade.
