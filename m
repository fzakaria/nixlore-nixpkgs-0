From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich.geodata: Frequent hash mismatches
Date: Fri, 15 Aug 2025 00:21:47 +0000
Message-ID: <433846.c3190268492@nixpkgs.nixlore.dev>
In-Reply-To: <433846@nixpkgs.nixlore.dev>
References: <433846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433846#issuecomment-3190268492
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having a different timestamp (aka URL) per file is the best option. I don't love fetching via archive.org but I would much rather pull in and fix the data at build time rather than needing the fetch to happen (and succeed) at runtime.
