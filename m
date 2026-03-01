From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caesura: 0.26.0 -> 0.27.0
Date: Sun, 01 Mar 2026 02:19:27 +0000
Message-ID: <495393.c3978877549@nixpkgs.nixlore.dev>
In-Reply-To: <495393@nixpkgs.nixlore.dev>
References: <495393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495393#issuecomment-3978877549
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@RogueOneEcho can you take a look at the failing test list and let me know if something is missing?~~

I haven't used `sox-ng` as it's not packaged and `caesura` is compatible with both. Will switch to it if and when `sox-ng` is packaged.

EDIT: never mind, should have read the log, they're failing _because_ they want `sox-ng`...
