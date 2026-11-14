From: "hmac" <hmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: skip test that fails on zlib 1.3.2
Date: Sat, 14 Nov 2026 17:17:17 +0000
Message-ID: <588231.c6881312873@nixpkgs.nixlore.dev>
In-Reply-To: <588231@nixpkgs.nixlore.dev>
References: <588231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588231#issuecomment-6881312873
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is fixed (as in, works with zlib 1.3.2) in a more recent naja version, although that version contains other changes that need dealing with, so it's not a drop-in replacement.
