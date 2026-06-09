From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] licomp-toolkit: init at 0.5.20
Date: Tue, 09 Jun 2026 09:16:58 +0000
Message-ID: <529429.c4658280031@nixpkgs.nixlore.dev>
In-Reply-To: <529429@nixpkgs.nixlore.dev>
References: <529429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529429#issuecomment-4658280031
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved the Darwin build issue. In `foss-flame`, we have `CONSIDERATIONS.md` and `considerations.md` with almost the same contents, but because Darwin is case-insensitive, having both files results in a conflict, and therefore different source hashes than other platforms.
