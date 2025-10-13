From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ruby3.3-mathematical
Date: Mon, 13 Oct 2025 08:47:46 +0000
Message-ID: <451485.c3396468039@nixpkgs.nixlore.dev>
In-Reply-To: <451485@nixpkgs.nixlore.dev>
References: <451485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451485#issuecomment-3396468039
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cedric-lamalle can you try current master
```
[kirillvr@hagi:~/nixpkgs]$ git show
commit 557f25ca18370029c7f641a7f7dfcf5612687d23 (HEAD -> master, origin/master, origin/HEAD)
Merge: 548791bebf4b bbfca0cdb7e4
Author: Ivan Mincik <ivan.mincik@gmail.com>
Date:   Mon Oct 13 08:41:06 2025 +0000

    mapnik: 4.1.1 -> 4.1.2 (#446919)


[kirillvr@hagi:~/nixpkgs]$ nix-build -A asciidoctor
/nix/store/k5lv5cvdv9r4rk0rxdbhzy0iwh3wj4v1-asciidoctor-2.0.23
```
this is on x86_64-linux
