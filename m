From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] licomp-toolkit: init at 0.5.20
Date: Tue, 09 Jun 2026 13:40:21 +0000
Message-ID: <529429.c4660347067@nixpkgs.nixlore.dev>
In-Reply-To: <529429@nixpkgs.nixlore.dev>
References: <529429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529429#issuecomment-4660347067
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Resolved the Darwin build issue. In `foss-flame`, we have `CONSIDERATIONS.md` and `considerations.md` with almost the same contents, but because Darwin is case-insensitive, having both files results in a conflict, and therefore different source hashes than other platforms.

The same happened with `licomp-oslc-handbook` for `licenses/` and `LICENSES/`, but we can't just delete these as we did for `foss-flame`, since the former is critical for the library's functionality. So the best option is to rename it upstream to something different (see https://github.com/hesa/licomp-oslc-handbook/issues/4).
