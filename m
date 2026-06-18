From: "cesarandreu" <cesarandreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yacreader: use libarchive decompression backend for RAR5 support
Date: Thu, 18 Jun 2026 01:38:37 +0000
Message-ID: <532829.c4737068225@nixpkgs.nixlore.dev>
In-Reply-To: <532829@nixpkgs.nixlore.dev>
References: <532829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532829#issuecomment-4737068225
X-GitHub-Login: cesarandreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the following commands and verified that it still works with the RAR 5 compressed .cbr comic file I used to test.

```sh
$ nix-shell -p nixpkgs-review --run 'nixpkgs-review pr 532829'
$ ./results/yacreader-x86_64-linux/bin/YACReader ~/Downloads/comic.cbr
```

With this I think I've completed everything that I'm able to do.
