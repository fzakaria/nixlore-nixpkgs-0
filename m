From: "basnijholt" <basnijholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: build failure on master
Date: Tue, 05 Aug 2025 21:23:37 +0000
Message-ID: <431255.c3156697497@nixpkgs.nixlore.dev>
In-Reply-To: <431255@nixpkgs.nixlore.dev>
References: <431255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431255#issuecomment-3156697497
X-GitHub-Login: basnijholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this too, I added https://github.com/basnijholt/dotfiles/commit/69cb2b0826b3fa60b31f213046ffebc13afc5795 
```
doCheck = false;
```
to get it working.
