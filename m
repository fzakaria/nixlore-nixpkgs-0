From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add withUpki option
Date: Mon, 26 Oct 2026 14:52:51 +0000
Message-ID: <578400.c6419104766@nixpkgs.nixlore.dev>
In-Reply-To: <578400@nixpkgs.nixlore.dev>
References: <578400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578400#issuecomment-6419104766
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a link to their patch handy for review purposes?

Unfortunately the Ubuntu Foundations Team doesn't seem to keep their stuff in a git repo. But you can see the original patch by going to their Launchpad [page](https://launchpad.net/~ubuntu-foundations-team/+archive/ubuntu/upki-preview/+packages) and clicking [diff from 3.5.5-1ubuntu3 (in Ubuntu) to 3.5.5-1ubuntu3.2+upki1](https://launchpad.net/~ubuntu-foundations-team/+archive/ubuntu/upki-preview/+files/openssl_3.5.5-1ubuntu3_3.5.5-1ubuntu3.2+upki1.diff.gz) (the attached patch is at the very bottom).

Because the linked package was last updated 2 months ago, I think Ubuntu may have moved away from patching `openssl` and instead patching downstream packages (ex. patching `curl`). Though there *is* interest in OpenSSL + upki integration (some details [here](https://github.com/openssl/openssl/discussions/31932#discussioncomment-19159833)). Not sure if you have an opinion either way on what to do about NixOS.
