From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Fri, 12 Sep 2025 21:56:35 +0000
Message-ID: <438765.c3286955779@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3286955779
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

offtopic response:
> I'm adding this in case any other inexperienced users run into this issue.

This stuff applies to basically every nixpkgs issue, though. I don't think it's to anyone's benefit to copy "how to update your channels" on every issue - that's what the wiki is for, and if people don't understand or can't find that info, we have a dedicated Q&A forum (https://discourse.nixos.org/).

Github issues are best used to narrow down the actual issue and discuss a fix for everyone, not individual tech issues. Github is not well-structured to act like a help forum, especially given the limited moderation tooling here.

Anyway... I've sent a PR at https://github.com/NixOS/nixpkgs/pull/442489, reviews are welcome.
