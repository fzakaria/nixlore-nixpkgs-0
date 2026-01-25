From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] samba: avoid shebang patching by using correct wrapPython
Date: Sun, 25 Jan 2026 13:22:48 +0000
Message-ID: <480390.c3796654332@nixpkgs.nixlore.dev>
In-Reply-To: <480390@nixpkgs.nixlore.dev>
References: <480390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480390#issuecomment-3796654332
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Checking for program 'asn1Parser' : not found

Oh wow impressive you detected that :ok_hand: . That is a regression of `strictDeps` being enabled, and it was easily fixed by adding `libtasn1` to `nativeBuildInputs`. See update to last 2 commits.
