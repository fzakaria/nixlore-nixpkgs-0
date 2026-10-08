From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ArtCraft legal status
Date: Thu, 08 Oct 2026 16:48:11 +0000
Message-ID: <571683.c6064734224@nixpkgs.nixlore.dev>
In-Reply-To: <571683@nixpkgs.nixlore.dev>
References: <571683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571683#issuecomment-6064734224
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to both the custom FSL-style license of artcraft and the dubious legality, it may be a good idea to at least manually mark each of these packages as "not cached by nixpkgs" for the time being. Though these are large Rust projects that take a long time to build.

I would be very happy if you would cache the build in nixpkgs. I want to use the full suite, and recompiling 7 big rust projects on a regular basis is gonna completely tank the performance of my NixOS system rebuild 😕.  So i would be happy if the nixpkgs cache stays enabled. 🙏 

Also, i dont think that the legality is dubious. The Adobe suite is written in a completely different language than the ArtCraft suite, so it is logically impossible for Adobe copyrighted code to be in Artcraft because not even the progamming language match.
You cannot copyright the concept of a photo/video editor. 

Krita also looks very similar to photoshop, has almost the same UI and same functionality of photoshop and its completely legal, because no code was copied from adobe and it is impossible copyright the abstract concept of a photo/video editor. Same thing applies to ArtCraft. Nixpkgs has no problem caching krita, so why should we act different for ArtCraft?

The decompilation concern is speculation. Nobody has pointed to any evidence of copying: no matching constants, tables, code structure or binary-only quirks. Infringement requires actual copying of protected expression, and ArtCraft explicitly documents a clean-room process based on public specs and observed behaviour, with no proprietary code, shaders or assets. If we rejected packages on the theoretical possibility that someone might have looked at a binary, very little reimplementation software would be packageable. If Adobe ever files a takedown or a credible claim, we can revisit, as we would with any package. But deciding upfront is the wrong approach in my opinion.

Even hypothetically, decompilation wouldn’t taint the code by itself. I asked AI to research this, and it pointed me to the following precedent cases: Sega v. Accolade (9th Cir. 1992) and Sony v. Connectix (9th Cir. 2000) held that disassembly as an intermediate step to understand functional elements is fair use, even when the result is a competing product. What matters is whether the final code contains protected expression, and there’s no indication it does.
