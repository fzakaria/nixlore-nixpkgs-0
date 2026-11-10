From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: fix system libraries
Date: Tue, 10 Nov 2026 21:42:21 +0000
Message-ID: <586408.c6780021854@nixpkgs.nixlore.dev>
In-Reply-To: <586408@nixpkgs.nixlore.dev>
References: <586408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586408#issuecomment-6780021854
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it failed for me:
```
  = note: /nix/store/k3qcc5pbdzfjrc0y1lxc8ljfya6qk1f0-binutils-2.46/bin/ld.bfd: cannot find -lsqlite3: No such file or directory
collect2: error: ld returned 1 exit status
error: could not compile `cooklang-sync-client` (lib) due to 1 previous error
```
I got the error when reviewing the PR enabling the cargo features, maybe it was only activated then.
