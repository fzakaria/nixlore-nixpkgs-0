From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: add apparmor paths for new go runtime
Date: Wed, 05 Nov 2025 21:04:38 +0000
Message-ID: <444413.r3424402695@nixpkgs.nixlore.dev>
In-Reply-To: <444413@nixpkgs.nixlore.dev>
References: <444413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444413#pullrequestreview-3424402695
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ah, thanks for the reminder. I wouldn't really know how to test `miniflux`.

That said, if JJ merged the abstraction upstream, i see little issue in adding it as a nix abstraction. Patching libapparmor would cause mass rebuilds and going through staging, that takes time and is not strictly necessary here.

You have my approval for apparmor things. @emilylange has voiced her dissatisfaction about apparmor in nixpkgs in https://github.com/NixOS/nixpkgs/pull/444352#issuecomment-3312592431. Taking that into consideration, i'll not be waiting for her approval and merge this as soon as the miniflux VM test succeeds on my machine.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
