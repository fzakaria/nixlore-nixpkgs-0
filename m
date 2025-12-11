From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Idea: Split moreutils into separate packages
Date: Thu, 11 Dec 2025 11:50:33 +0000
Message-ID: <469882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469882
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why?

- One package per type of functionality seems more natural than a grab-bag of functionality
- Smaller packages mean smaller downloads for code which doesn't need all of them
- moreutils' `parallel` conflicts with GNU Parallel, and the debugging+workaround is non-trivial
- Would make [search results for commands](https://search.nixos.org/packages?channel=unstable&query=sponge) more obvious
- Similar to how other compound packages (like coreutils and GNOME) have variants or partial packages

Why not?

- Might be difficult, depending on how moreutils is structured

@k0ral @pSub What do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/469882
