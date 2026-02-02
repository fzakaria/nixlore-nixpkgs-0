From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: formats.libconfig: lists are enclosed in parentheses instead of brackets
Date: Mon, 02 Feb 2026 03:49:32 +0000
Message-ID: <484713.c3832752640@nixpkgs.nixlore.dev>
In-Reply-To: <484713@nixpkgs.nixlore.dev>
References: <484713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484713#issuecomment-3832752640
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The picom issue was addressed by reverting the PR in question (#484717).

As discussed in https://github.com/NixOS/nixpkgs/pull/480156, `formats.libconfig` is behaving correctly here:

- `()` is used for lists (by default).
- `[]` is used for arrays and can be explicitly requested with an `mkArray` function provided by the `libconfig` formatter.

Closing because the the visible issue (picom) has been addressed and the underlying behavior of `formats.libconfig` is correct.
