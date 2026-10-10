From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Sat, 10 Oct 2026 21:59:25 +0000
Message-ID: <571418.c6102620869@nixpkgs.nixlore.dev>
In-Reply-To: <571418@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#issuecomment-6102620869
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gaelj Thanks for the pointer and for the `craft-fonts` example — that lines up with what upstream expects at build time (`CRAFT_FONTS_DIR` / `CRAFT_FONTS_REQUIRED`).

Before I wire `craftFonts` into this derivation (and the same pattern into the other ArtCraft PRs), I wanted to check with you: are you planning to open a `craft-fonts: init at 0.1.0` PR yourself, or would you prefer I submit one based on your commit and list you as maintainer?

Happy either way; I just want to avoid duplicating work. I’ll handle `dbus` in the runtime deps separately for the file-picker issue WiredMic reported.
