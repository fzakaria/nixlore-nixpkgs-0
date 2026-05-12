From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxmt: init at 0.80
Date: Tue, 12 May 2026 00:22:32 +0000
Message-ID: <519111.c4426224501@nixpkgs.nixlore.dev>
In-Reply-To: <519111@nixpkgs.nixlore.dev>
References: <519111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519111#issuecomment-4426224501
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, and I know that Rosetta2 has also been deprecated by Apple, but currently there is no viable alternative to play many games on an Apple Silicon device running macOS.

The Wine situation is definitely not good. That’s why I’m planning to continue using 26.05 for my FFXIV derivation (at least until they do something to deal with the deprecation — I wouldn’t mind a native port). It has been suggested that we keep enough of x86_64-darwin going for Wine, but we don’t know when x86_64 support in the SDK will be dropped.
