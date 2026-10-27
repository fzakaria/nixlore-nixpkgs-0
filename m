From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld-wrapper.sh: Fix the fix for #454199 & add a fast path to symlink resolution
Date: Tue, 27 Oct 2026 21:46:56 +0000
Message-ID: <566486.c6454417367@nixpkgs.nixlore.dev>
In-Reply-To: <566486@nixpkgs.nixlore.dev>
References: <566486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566486#issuecomment-6454417367
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up:

- #579802

implements the left-to-right walk I described above. It includes @roberth's regression tests from here (credited as co-author), along with tests for ancestor symlinks and for `..` after a symlink, both inside and outside the store.

@spwhitton, I hope I’m not stepping on your re-roll. I'd appreciate your review, and if you've already started on something, I'm happy to compare notes or fold it in!
