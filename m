From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Factor out the NixOS `meta.maintainers` module
Date: Sun, 10 Aug 2025 13:56:07 +0000
Message-ID: <431450.c3172650578@nixpkgs.nixlore.dev>
In-Reply-To: <431450@nixpkgs.nixlore.dev>
References: <431450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431450#issuecomment-3172650578
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slightly off-topic, but that's ok!

You're right. I don't want to bother the docs and website folks with this yet, but in principle I agree and we should move in that direction.
For now afaict the main implementation is in NixOS so it makes sense from a UX perspective, but that should change.
We do have some wave-particle duality going on here, whether the main value is in modularity/composition or portability. If we were to widely disagree on portability, we could skip that aspect and document everything in the NixOS manual, but I don't think that's where we're heading.

Some of it definitely belongs in NixOS though, as it is one of the configuration systems that supports those service modules.
