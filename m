From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rssguard: 4.8.6 -> 5.2.5, modernize, add Darwin support
Date: Fri, 16 Oct 2026 12:44:49 +0000
Message-ID: <574680.c6215779937@nixpkgs.nixlore.dev>
In-Reply-To: <574680@nixpkgs.nixlore.dev>
References: <574680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574680#issuecomment-6215779937
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's untested. I don't have Darwin devices. The build log gives me the confidence that it will work as intended, but obviously would appreciate Darwin users to verify. I'm willing to drop the commit otherwise.

The motivation for this MR is to deal with the build errors with the bot this year: https://nixpkgs-update-logs.nixos.org/rssguard/
