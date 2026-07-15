From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Wed, 15 Jul 2026 09:16:49 +0000
Message-ID: <540863.c4978930099@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#issuecomment-4978930099
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260715091649.0LWhRnjt8SE2ISGr5ntmI2N-7aa1184HK-8ksvbMwKA@z>

@roberth thanks for further expanding on where you're coming from - i think i understand it a bit better now.

> the actual tradeoff is between 3 and 4
> 4. delivering portable modular services with minimal feature set. (shorter path to production-worthiness)

wait, is this one intended to mean 'add stuff to the modular service interface'? (if so, isn't that just additive, rather than bringing any sort of trade-off?)

> the faux portability is solvable by making the expectations explicit

what did you have in mind here?
