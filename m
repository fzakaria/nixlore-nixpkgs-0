From: "Luvrok" <Luvrok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ArtCraft legal status
Date: Thu, 08 Oct 2026 12:06:38 +0000
Message-ID: <571683.c6059485533@nixpkgs.nixlore.dev>
In-Reply-To: <571683@nixpkgs.nixlore.dev>
References: <571683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571683#issuecomment-6059485533
X-GitHub-Login: Luvrok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The projects describe themselves as clean-room rewrites made from scratch (for example, PhotoCraft's PSD support is based on Adobe's public spec), not as decompiled code. So I'm not sure the "decompile" part is accurate. If someone has evidence of decompiled code or Adobe assets in the repos, that would be a real problem, but I haven't seen any. Making a replacement for an Adobe app isn't a problem by itself. nixpkgs already has GIMP, Krita, Inkscape, Kdenlive and darktable. The only real question is whether the clean-room claim is true. It would help if upstream explained how they did it. I'm not a lawyer, and I'm not sure about this part, maybe the packages could be set up so Hydra doesn't build and cache binaries, so nixpkgs doesn't distribute them. I don't know if that would actually help legally. anyway, good question though, but project looks very good
