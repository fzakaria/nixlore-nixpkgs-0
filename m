From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel: 0.21.1 -> 0.21.2, build with no_self_update tag
Date: Fri, 13 Nov 2026 15:42:35 +0000
Message-ID: <587666.c6857733646@nixpkgs.nixlore.dev>
In-Reply-To: <587666@nixpkgs.nixlore.dev>
References: <587666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587666#issuecomment-6857733646
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will fail on darwin until the next update, since we didn't skip the tests or applied the upstream fix as a patch.

The update bot will attempt to update the package in a day, so that should fix the darwin build. 

@arunoruto have you checked if the package updates cleanly using the maintainers script?

Edit: I just tested, it failed for me due to the firewall settings, but that's not a packaging problem. The update bot should work just fine.
