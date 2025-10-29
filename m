From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Wed, 29 Oct 2025 12:03:09 +0000
Message-ID: <449896.c3461163343@nixpkgs.nixlore.dev>
In-Reply-To: <449896@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#issuecomment-3461163343
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While GitHub might show merge conflicts, these should be trivial to resolve - aka git will do it automatically, because the files are not changed in this commit and just move. Git detects these as renames.

On the flip side, if we kept the files int he same structure, it would be quite hard to see which of them should be auto-loaded and which are included manually. All the regular by-name semantics would not apply. nixpkgs-vet could certainly not deal with that either (once it supports this in the first place).

So, I don't think this is actually an option.
