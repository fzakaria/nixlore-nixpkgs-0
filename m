From: "EtienneLescot" <EtienneLescot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openscreen: upstream archived, package frozen at 1.4.0 with a dead homepage
Date: Thu, 20 Aug 2026 14:37:38 +0000
Message-ID: <554708.c5357399651@nixpkgs.nixlore.dev>
In-Reply-To: <554708@nixpkgs.nixlore.dev>
References: <554708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554708#issuecomment-5357399651
X-GitHub-Login: EtienneLescot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understood — thanks for saying so, and for having packaged it in the first place.

I've opened #554713: it adds me to the maintainer list and to this package's `meta.maintainers`, and takes you off it, so there's nothing left for you to do here. Say the word if I've read your message too broadly and you'd rather stay on.

It's maintainership only — `src` and `version` are untouched on purpose, for the reasons in the issue above. The re-point to the continuation will be a separate PR once the native components and the ffmpeg download are actually packaged, rather than a bump that builds and launches without an export path.
