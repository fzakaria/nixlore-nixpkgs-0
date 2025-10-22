From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ChowKick: fix build with cmake 4
Date: Wed, 22 Oct 2025 20:02:41 +0000
Message-ID: <453577.c3434020080@nixpkgs.nixlore.dev>
In-Reply-To: <453577@nixpkgs.nixlore.dev>
References: <453577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453577#issuecomment-3434020080
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea how to use chowkick but inside nixpkgs-review it segfaults on --help:
```
[nix-shell:~/.cache/nixpkgs-review/pr-453577]$ results/chow-kick-x86_64-linux/bin/ChowKick  --help
Segmentation fault         (core dumped)results/chow-kick-x86_64-linux/bin/ChowKick --help
```
is it normal ?
