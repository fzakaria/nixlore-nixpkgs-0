From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fish: 4.1.2 -> 4.2.0
Date: Mon, 10 Nov 2025 18:34:04 +0000
Message-ID: <460330.c3513326241@nixpkgs.nixlore.dev>
In-Reply-To: <460330@nixpkgs.nixlore.dev>
References: <460330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460330#issuecomment-3513326241
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Running phase: unpackPhase
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> unpacking source archive /nix/store/yijnd98rbb77vx0ll37ajwfaalkvbrkk-fish-4.2.0/share/fish/tools/create_manpage_completions.py
> unpacking source archive /nix/store/yijnd98rbb77vx0ll37ajwfaalkvbrkk-fish-4.2.0/share/fish/tools/deroff.py
> cp: cannot stat '/nix/store/yijnd98rbb77vx0ll37ajwfaalkvbrkk-fish-4.2.0/share/fish/tools/deroff.py': No such file or directory
> do not know how to unpack source archive /nix/store/yijnd98rbb77vx0ll37ajwfaalkvbrkk-fish-4.2.0/share/fish/tools/deroff.py
> ```
The create_manpage_completions.py already includes deroff.py, so deroff.py is no longer needed separately.
