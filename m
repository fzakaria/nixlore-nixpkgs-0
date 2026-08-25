From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.viser: 1.0.30 -> 1.1.0
Date: Tue, 25 Aug 2026 18:29:53 +0000
Message-ID: <556407.r5022539115@nixpkgs.nixlore.dev>
In-Reply-To: <556407@nixpkgs.nixlore.dev>
References: <556407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556407#pullrequestreview-5022539115
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
nix-shell -p 'python3.withPackages(p: [p.example-robot-data p.viser])' --command python 
Python 3.14.7 (main, Aug  5 2026, 10:29:49) [GCC 15.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from example_robot_data import load
>>> talos = load("talos", display=True)
╭──────────────── viser ────────────────╮
│             ╷                         │
│   HTTP      │ http://localhost:8080   │
│   Websocket │ ws://localhost:8080     │
│             ╵                         │
╰───────────────────────────────────────╯
```
https://github.com/user-attachments/assets/10ce3669-ca74-4fce-b574-124b1bcb297d

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
