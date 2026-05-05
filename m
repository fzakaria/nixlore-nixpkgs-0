From: "zeri42" <zeri42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] addchain: init at 0.4.0
Date: Tue, 05 May 2026 09:35:25 +0000
Message-ID: <515093.c4378081452@nixpkgs.nixlore.dev>
In-Reply-To: <515093@nixpkgs.nixlore.dev>
References: <515093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515093#issuecomment-4378081452
X-GitHub-Login: zeri42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used nixpkgs-review, it builds and seems to work I only ran one test. lgtm
```
[nix-shell:~/.cache/nixpkgs-review/pr-515093]$ addchain search 65537
addchain: expr: "65537"
addchain: hex: 10001
addchain: dec: 65537
addchain: best: opt(dictionary(sliding_window(4),heuristic(use_first(halving,delta_largest))))
addchain: cost: 17
return  1 << 16 + 1
```
