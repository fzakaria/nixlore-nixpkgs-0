From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] zig: replace generated dependencies with fixed-output derivations
Date: Tue, 05 May 2026 06:55:15 +0000
Message-ID: <438523.rc3186558179@nixpkgs.nixlore.dev>
In-Reply-To: <438523.patch.85c36b9a739c@nixpkgs.nixlore.dev>
References: <438523@nixpkgs.nixlore.dev> <438523.patch.85c36b9a739c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438523#discussion_r3186558179
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/zig.section.md b/doc/hooks/zig.section.md

Found this following the Discourse ping, and felt like reiterating that "one big FOD" also means poorer build (fetch) memoization, which also e.g. raises the bar for how stable the network connection must be. On a side note, I've heard opinions that "Zig is good for bootstrap", and this makes me wonder what the Zig story in Nixpkgs is, and whether we need to rely on lock files in the first place
