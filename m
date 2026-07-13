From: "C4n4m1" <C4n4m1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs: segmentation fault
Date: Mon, 13 Jul 2026 12:07:27 +0000
Message-ID: <541216.c4957760586@nixpkgs.nixlore.dev>
In-Reply-To: <541216@nixpkgs.nixlore.dev>
References: <541216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541216#issuecomment-4957760586
X-GitHub-Login: C4n4m1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### At the latest commit : 

```sh
❯ /nix/store/zvj0hl7rhh0ccr5vkcg3ijs3xm3sgyac-nodejs-24.16.0/bin/node # this is the one you have 
fish: Job 1, '/nix/store/zvj0hl7rhh0ccr5vkcg3…' terminated by signal SIGSEGV (Address boundary error)

> nix-shell -p nodejs
...
[nix-shell:~]$ which node
/nix/store/zvj0hl7rhh0ccr5vkcg3ijs3xm3sgyac-nodejs-24.16.0/bin/node
```

### At my system commit :
/nix/store/zvj0hl7rhh0ccr5vkcg3ijs3xm3sgyac-nodejs-24.16.0/bin/node
