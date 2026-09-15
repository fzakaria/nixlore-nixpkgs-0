From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Tue, 15 Sep 2026 08:18:22 +0000
Message-ID: <442017.rc4013497666@nixpkgs.nixlore.dev>
In-Reply-To: <442017.rc3693173439@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.rc3693173439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r4013497666
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md

@SomeoneSerge Would you like to file a PR/issue/RFC proposing such mechanisms?

Structured attributes are here to stay.
We have been requiring all new packages defined under pkgs/by-name to use `__structuredAttrs = true`.
More and more build helpers now sets `__structuredAttrs = true` unconditionally for its result derivations.

Blocking a PR indefinitely for a not-yet-exist proposal sounds counter-productive.
