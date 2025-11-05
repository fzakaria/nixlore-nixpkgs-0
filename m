From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] librewolf-unwrapped: 144.0 -> 144.0.2
Date: Wed, 05 Nov 2025 09:30:40 +0000
Message-ID: <458588.c3490141529@nixpkgs.nixlore.dev>
In-Reply-To: <458588@nixpkgs.nixlore.dev>
References: <458588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458588#issuecomment-3490141529
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please actually test whether browsers work:
- starts
- check `about:support` (library versions are what you expect to make sure no unexpected things get vendored, encoding/decoding support etc)
- check media is playing
- check librewolf patches have an effect (e.g. checking the librewolf cookie toggle), we had bugs where LW patches would just be ignored and the browser would be virtually identical to upstream firefox.

While a build on both linux platforms is nice, checking these things on at least one graphical system is good practice. You can use `nix-copy-closure` to download a built browser from a community builder if you are building on a different machine than you use for testing and don't want to permanently add the builder with keys.
