From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Fri, 10 Apr 2026 20:39:59 +0000
Message-ID: <507728.c4226604937@nixpkgs.nixlore.dev>
In-Reply-To: <507728@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#issuecomment-4226604937
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As talked about here: https://github.com/NixOS/nixpkgs/pull/507728#discussion_r3066110980

I couldn't figure out a way to make the proprietary rust cli discord ships to download a specific version of discord, so I think best approach might be to just bootstrap it ourselves

If anyone else could figure out how to bend the CLI to behave feel free to let me know, but from what I saw it isn't really possible

I'm leaving https://github.com/NixOS/nixpkgs/pull/507728/changes/0e6d04f6d45350bdc0c61a857608bb788fee2478 as separate commit for easier review (previous commit https://github.com/NixOS/nixpkgs/pull/507728/changes/f4c3856a87859cc521074e2ae0f5851d4cef2cf4) - but if we can't find better solution, I'll squash this one
