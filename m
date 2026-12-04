From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add alternative init system backends and NixOS compatibility toggles for FreeBSD systems
Date: Fri, 04 Dec 2026 17:13:31 +0000
Message-ID: <564014.c7418625054@nixpkgs.nixlore.dev>
In-Reply-To: <564014@nixpkgs.nixlore.dev>
References: <564014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564014#issuecomment-7418625054
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whoops, looks like from the modular services working group we hadn't noticed this PR so far (afaik) - we could probably use some feedback on how to make it easier for people to find/tag us and/or use the github label.

on the change here, i'm feeling uncomfortable with the approach giving `lib.services` exhaustive notion of some centralized top-down `system.initSystem` enum (here: systemd, dinit, runit, s6, rc.d).

i have suggested a decentralized approach at #540863. that makes sure the generic (non-NixOS) side has no notion of where it is used, instead just offering info, that then any consumers (NixOS, others) can use as they see fit, be it from outside nixpkgs.
as a disclaimer, that's been a topic of discussion at the modular services working group, as you may notice from its unmerged status.

given your interest in modular services, consider joining our matrix channel, where we organize bi-weekly meetings as well.
