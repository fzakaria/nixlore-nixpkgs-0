From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt: unstable-2022-10-24 -> 1.0.1
Date: Wed, 29 Oct 2025 02:36:29 +0000
Message-ID: <453987.c3459390584@nixpkgs.nixlore.dev>
In-Reply-To: <453987@nixpkgs.nixlore.dev>
References: <453987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453987#issuecomment-3459390584
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > http_server_ui/main.wasm
> 
> Make sure you're running `make` or `make build` which causes this to build. Without it mgmt won't compile because you didn't build it.

Does the Makefile rely on the source being in a git repo?  I'm getting this error:

```
fatal: not a git repository (or any of the parent directories): .git
fatal: not a git repository (or any of the parent directories): .git
```
