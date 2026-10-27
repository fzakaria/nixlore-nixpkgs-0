From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2026-10-26
Date: Tue, 27 Oct 2026 07:06:19 +0000
Message-ID: <579307.c6435904888@nixpkgs.nixlore.dev>
In-Reply-To: <579307@nixpkgs.nixlore.dev>
References: <579307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579307#issuecomment-6435904888
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > i remember why i swapped back to tracking main and lts, there were some instances before that main would be the latest in terms of kernel version over edge and i kinda got tired of that inconsistency
> 
> Ah, I see. IMO, what we're doing now is definitely better. Although, we could probably rename the attribute to reduce confusion (e.g. `linux_xanmod_main`).

true, we should collapse both `linux_xanmod_latest` and `linux_xanmod_stable` into one attribute
