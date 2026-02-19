From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 145.0.3800.58 -> 144.0.3719.115
Date: Thu, 19 Feb 2026 14:03:39 +0000
Message-ID: <492101.c3927507967@nixpkgs.nixlore.dev>
In-Reply-To: <492101@nixpkgs.nixlore.dev>
References: <492101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492101#issuecomment-3927507967
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe we should revert, given that the previous release is now susceptible to several CVEs. We could consider reverting and marking it as vulnerable, but I'm hesitant. Upstream really needs to fix the .deb availability and release the latest version properly.

@mdaniels5757, do you have any suggestions on how to handle this? Version 144.0.3719.115 is significantly outdated and carries known security risks.
