From: "mornepousse" <mornepousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coin3d: link zlib instead of dlopening it at runtime
Date: Sun, 16 Aug 2026 07:04:51 +0000
Message-ID: <553049.c5306242731@nixpkgs.nixlore.dev>
In-Reply-To: <553049@nixpkgs.nixlore.dev>
References: <553049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553049#issuecomment-5306242731
X-GitHub-Login: mornepousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through the eight flags as you suggested.
bzip2 is demonstrably affected: same glue error, same mechanism, and I've verified the before-and-after.
GLU, FreeType, and fontconfig likely share the same bug, but I don’t have a reproducible symptom without an OpenGL context—I’ll test that.
Should I add bzip2 to this PR, or create a second one?
