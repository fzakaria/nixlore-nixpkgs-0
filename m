From: "Mershl" <Mershl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fex
Date: Mon, 17 Aug 2026 17:31:40 +0000
Message-ID: <553274.c5318212895@nixpkgs.nixlore.dev>
In-Reply-To: <553274@nixpkgs.nixlore.dev>
References: <553274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553274#issuecomment-5318212895
X-GitHub-Login: Mershl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andre4ik3 downgrading fmt from `fmt` (which resolves to 12.2) to `fmt_11` works around the build error. upstream already uses fmt 12.2 in their build of fex-2608, though 2608 fails with the same error of this issue on nixpkgs.
