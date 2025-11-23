From: "CodeF53" <CodeF53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godsvg: init at 1.0-alpha14
Date: Sun, 23 Nov 2025 10:43:52 +0000
Message-ID: <455707.c3567810873@nixpkgs.nixlore.dev>
In-Reply-To: <455707@nixpkgs.nixlore.dev>
References: <455707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455707#issuecomment-3567810873
X-GitHub-Login: CodeF53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like ci did an oopsie because it works just fine for me with 
```bash
nix run github:mochienya/nixpkgs/godsvg#godsvg
```
and the ci error is it failing to find the commit when searching for the wrong hash

is there a way to rerun ci?
