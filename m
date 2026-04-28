From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modular services: porting legacy modules consisting of multiple services
Date: Tue, 28 Apr 2026 20:31:48 +0000
Message-ID: <490688.c4338839039@nixpkgs.nixlore.dev>
In-Reply-To: <490688@nixpkgs.nixlore.dev>
References: <490688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490688#issuecomment-4338839039
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from [matrix](https://matrix.to/#/!skjfPnBZwrJbAxHTxh:nixos.org/$trZhh6jncSbGbsyeEqKNTgm4k3j4zOjF5DejV9J0um0?via=nixos.org&via=matrix.org&via=nixos.dev):

kiara:
> a modular service is expected to actually be scoped to one (systemd) service, which doesn't fit with our previous setting of like 'web service A can trigger db service B'

roberth:
> doesn't have to be. they can be nested groupings of services as well. This nesting could be used as a "poor man's dependency wiring system", as a module that defines multiple has the capability to set up those dependencies, but an alternative like contracts is still desirable, so that e.g. unique db per app does not become a requirement
