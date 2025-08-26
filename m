From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygls: 1.3.1 -> 2.0.0a6
Date: Tue, 26 Aug 2025 15:12:10 +0000
Message-ID: <436353.c3224599648@nixpkgs.nixlore.dev>
In-Reply-To: <436353@nixpkgs.nixlore.dev>
References: <436353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436353#issuecomment-3224599648
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge won't help: users of `pygls` would still be broken, even if `pygls` itself builds successfully. The actual fix will likely be in https://github.com/NixOS/nixpkgs/pull/436449, where `pygls` is split to old version with pinned `lsprotocol` (to fix the build), and the new alpha version (to start migrating users). This automatic update would not help much, see the report of failed packages.
