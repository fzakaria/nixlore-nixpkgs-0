From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygls: pin at 1.3.1, init at 2.0.0a1
Date: Tue, 26 Aug 2025 21:30:28 +0000
Message-ID: <436449.c3225796239@nixpkgs.nixlore.dev>
In-Reply-To: <436449@nixpkgs.nixlore.dev>
References: <436449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436449#issuecomment-3225796239
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue we're seeing with pygls is caused by a version bump with lsprotocol. Instead of pinning an old version of pygls and switching to alpha release, we should stick to the stable release and pin lsprotocol 2023.0.1 instead (like how drupol is currently working around the issue: https://github.com/NixOS/nixpkgs/issues/437024#issuecomment-3222774028). 

We'll eventually have to support both 1.3.1 & 2.0.0, but I only think we should start doing that once 2.0.0 is officially released.
