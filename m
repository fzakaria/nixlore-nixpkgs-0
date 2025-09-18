From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] blackmagic-desktop-video: 14.4.1 -> 15.0, add updateScript
Date: Thu, 18 Sep 2025 12:24:08 +0000
Message-ID: <444015.c3307169402@nixpkgs.nixlore.dev>
In-Reply-To: <444015@nixpkgs.nixlore.dev>
References: <444015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444015#issuecomment-3307169402
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Decklink fails to build on stable currently, due to an upstream patch having been taken down (see https://github.com/NixOS/nixpkgs/issues/442393 )

Though this is technically a feature update, given the alternative is that 25.05 doesn't have a working kernel plugin at all, I think backporting in this case is justified.

> [!WARNING]
> Quick note to maintainers: pls do NOT merge yet. I want to test this locally first.
> 
> I will approve this PR once I've done so :)
