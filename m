From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: make `separateDebugInfo` work without broken symlinks
Date: Sat, 30 Aug 2025 13:21:03 +0000
Message-ID: <438291.c3239260601@nixpkgs.nixlore.dev>
In-Reply-To: <438291@nixpkgs.nixlore.dev>
References: <438291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438291#issuecomment-3239260601
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried moving everything in `postFixup` to `preFixup` (appended to the current optional string), and that still works. Is that what you mean, or do you want to define a full `fixupPhase`?
