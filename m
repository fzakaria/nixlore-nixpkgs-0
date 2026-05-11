From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxmt: init at 0.80
Date: Mon, 11 May 2026 23:41:39 +0000
Message-ID: <519111.c4426049620@nixpkgs.nixlore.dev>
In-Reply-To: <519111@nixpkgs.nixlore.dev>
References: <519111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519111#issuecomment-4426049620
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this. I looked at packaging this a while back, but I got distracted, and it became a low priority when I saw it depended on the GPTK patches to Wine (specifically the `winemac.drv` changes). Is that still true?

> I am aware that x86_64-darwin support is being sunset, but this currently has plenty of utility for aarch64-darwin systems running Windows games under Wine+Rosetta2 (at least that's my use case).

Dropping x86_64-darwin support also means dropping support for Rosetta 2 on aarch64-darwin.
