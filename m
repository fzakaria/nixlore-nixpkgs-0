From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvchecker: 2.18 -> 2.19; modernize
Date: Sat, 20 Sep 2025 11:07:06 +0000
Message-ID: <444446.c3314900093@nixpkgs.nixlore.dev>
In-Reply-To: <444446@nixpkgs.nixlore.dev>
References: <444446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444446#issuecomment-3314900093
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am i doing something wrong? I used the example from the doc:
```
[nix-shell:~/.cache/nixpkgs-review/pr-444446]$ nvfetcher -c nvfetcher.toml 
nvfetcher: Failed to parse config file: Decode error at '.src': Field does not exist

CallStack (from HasCallStack):
  error, called at app/Main.hs:33:15 in main:Main
```
