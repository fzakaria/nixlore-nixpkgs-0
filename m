From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need to customize the mirror list when using graphical installation
Date: Fri, 23 Jan 2026 03:46:52 +0000
Message-ID: <482754.c3788028773@nixpkgs.nixlore.dev>
In-Reply-To: <482754@nixpkgs.nixlore.dev>
References: <482754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482754#issuecomment-3788028773
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there. Unlike Arch and similar distributions you may be used to, NixOS does not have the concept of a mirror list. The channels CDN should direct you to the nearest or most available S3 bucket for binary replacements at any given time.

As for the speed of your connection, there is little that can be done. Assuming there is no fault with your local or national internet service, the speed of the binary cache is determined by Fastly, not any Nixpkgs maintainer. I would recommend running internet connectivity diagnostics on your computer and network to ensure this isn't an issue on your end.

Since there's nothing Nixpkgs can do about this, I'll be closing this issue.
