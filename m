From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2026-10-26
Date: Tue, 27 Oct 2026 06:40:12 +0000
Message-ID: <579307.c6435526228@nixpkgs.nixlore.dev>
In-Reply-To: <579307@nixpkgs.nixlore.dev>
References: <579307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579307#issuecomment-6435526228
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should linux_xanmod_latest be 7.3?
> 
> [dl.xanmod.org/changelog/7.3/ChangeLog-7.3.0-xanmod1.gz](https://dl.xanmod.org/changelog/7.3/ChangeLog-7.3.0-xanmod1.gz)

this used to be my policy, but... (see below)

> But please note that the edge variant may be unstable, which is part of the reason we're not targeting it here in the first place.

i remember why i swapped back to tracking main and lts, there were some instances before that main would be the latest in terms of kernel version over edge and i kinda got tired of that inconsistency
