From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: Untangle part 0
Date: Thu, 05 Feb 2026 18:58:53 +0000
Message-ID: <487338.c3855589784@nixpkgs.nixlore.dev>
In-Reply-To: <487338@nixpkgs.nixlore.dev>
References: <487338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487338#issuecomment-3855589784
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking this on. I’ve had rewriting the Wine packaging on my list if things to do, but it’s way down the list after Swift and a bunch of Darwin stuff.

We really should be able to build aarch64 with Fex, but the derivation needs work for that to happen. It’s tied pretty heavily to Intel right now.
