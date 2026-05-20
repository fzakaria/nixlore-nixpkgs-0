From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: use `fetchzip` instead of `fetchurl` for fetching zips?
Date: Wed, 20 May 2026 19:14:31 +0000
Message-ID: <498552.c4501780878@nixpkgs.nixlore.dev>
In-Reply-To: <498552@nixpkgs.nixlore.dev>
References: <498552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498552#issuecomment-4501780878
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO I prefer fetchurl over fetchzip when possible because it is compressed in the store, and is then unpacked at runtime in the unpack phase saving disk space. Which while disk space is cheap, my work computer doesn't have a lot because it has a lot of stuff on it.
