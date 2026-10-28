From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf: Launching any JACK clients cause segmentation faults. (originally filed as pipewire)
Date: Wed, 28 Oct 2026 07:30:26 +0000
Message-ID: <579810.c6463317129@nixpkgs.nixlore.dev>
In-Reply-To: <579810@nixpkgs.nixlore.dev>
References: <579810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579810#issuecomment-6463317129
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 16\. OK, that's not very informative. Just to make sure there's no disk corruption nonsense, can you try running `nix-store --verify --check-contents`?

Nope, no disk corruption nonsense
```
❯ nix-store --verify --check-contents 
reading the Nix store...
checking path existence...
checking link hashes...
checking store hashes...
kei@substrate:~ took 30m43s  
```
