From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-continuwuity: 0.5.10 -> 26.6.1
Date: Sat, 11 Jul 2026 12:01:52 +0000
Message-ID: <540449.c4945534668@nixpkgs.nixlore.dev>
In-Reply-To: <540449@nixpkgs.nixlore.dev>
References: <540449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540449#issuecomment-4945534668
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if we should backport this @ShyAssassin, given the breaking changes and the irreversible database migrations. As far as I know there is no security reason to do so, so I do not think this is acceptable for the release channel. If we do end up backporting we should at least add some release notes.
