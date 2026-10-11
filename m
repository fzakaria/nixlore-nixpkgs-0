From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Sun, 11 Oct 2026 13:26:27 +0000
Message-ID: <572622.c6109508121@nixpkgs.nixlore.dev>
In-Reply-To: <572622@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#issuecomment-6109508121
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer. I don’t think #495640 applies here: that tracking issue is about packages that install into `$out/share/fonts` and should migrate to the `installFonts` hook.

`craft-fonts` is a data-only bundle for ArtCraft’s build-time `CRAFT_FONTS_DIR` (fonts live under `$out/fonts/`, matching [storytold/craft-fonts](https://github.com/storytold/craft-fonts)), not a fontconfig-facing package. Happy to adjust if you see a nixpkgs convention I’m missing.
