From: "ojsef39" <ojsef39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: not pulled from cache using nixos-unstable instead of nixpks-unstable
Date: Sun, 07 Sep 2025 13:13:11 +0000
Message-ID: <440352.c3263767982@nixpkgs.nixlore.dev>
In-Reply-To: <440352@nixpkgs.nixlore.dev>
References: <440352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440352#issuecomment-3263767982
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is working as intended. `nixos-unstable` is the channel for the NixOS GNU/_Linux_ distribution. As such, the channel advances with no regard to Darwin builds finishing or being done at all. `nixpkgs-unstable`, on the other hand, does include Darwin builds and would not advance if LLVM isn't in cache.


Ahhh, i see thank you very much for the detailed explanation, then i'll switch over to nixpkgs-unstable for good :) 

Should i close this issue then?
