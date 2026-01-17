From: "TorosFanny" <TorosFanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qcad: fix icon attribute in desktop file for proper display
Date: Sat, 17 Jan 2026 04:31:00 +0000
Message-ID: <480678.c3762640223@nixpkgs.nixlore.dev>
In-Reply-To: <480678@nixpkgs.nixlore.dev>
References: <480678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480678#issuecomment-3762640223
X-GitHub-Login: TorosFanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestion! Totally agree that a patch for a single-line change is overkill. I'll replace the patch with substituteInPlace in the installPhase (right after installing the desktop file) — that's much cleaner and aligns with Nixpkgs conventions.
