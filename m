From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.05] linux/hardened/patches: Hardened Linux kernel updates 2025-11-06
Date: Thu, 06 Nov 2025 15:40:52 +0000
Message-ID: <458993.c3497896845@nixpkgs.nixlore.dev>
In-Reply-To: <458993@nixpkgs.nixlore.dev>
References: <458993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458993#issuecomment-3497896845
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The hash in the "cherry-picked from" message is wrong.
> 
> the hash [aeb70ea](https://github.com/NixOS/nixpkgs/commit/aeb70eaff691d9c68429f3ece8b622dc5fcd768f) exists in master branch. Or should I use the hash of the merge [c8f9f47](https://github.com/NixOS/nixpkgs/commit/c8f9f47b3bf3fa7ae50bc7d5fee3513f5e98dca1) ?

The issue is that the check was run before the merge into the main branch so the commit didn't exist when it was checked for
