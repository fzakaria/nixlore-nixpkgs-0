From: "fredclausen" <fredclausen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skia: 144-unstable-2025-12-02 -> 148-unstable-2026-06-23, ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-07-06
Date: Fri, 17 Jul 2026 17:58:38 +0000
Message-ID: <539002.c5006020334@nixpkgs.nixlore.dev>
In-Reply-To: <539002@nixpkgs.nixlore.dev>
References: <539002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539002#issuecomment-5006020334
X-GitHub-Login: fredclausen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the thorough review — this was really helpful. I've pushed the requested changes:

- Dropped the [ -e ] guard so it wraps Ladybird unconditionally (fails loudly if it's ever missing).
- Removed the redundant comment block and inlined the caBundle definition, keeping only the "drop once upstream fixes this" note.
- Removed the wrapQtAppsHook ordering comment.
- Extended the --certificate wrapper to Darwin (details in the thread above).

On the LLM comments specifically: I used it to make the mechanical edits easier, but I should have been more critical about which comments actually earned their place — that's on me. I'm still getting up to speed on the deeper nixpkgs conventions, so I appreciate the patience.
