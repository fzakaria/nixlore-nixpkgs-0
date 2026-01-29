From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Thu, 29 Jan 2026 18:09:24 +0000
Message-ID: <483584.c3819356261@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3819356261
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW all my machines are:

```
$ cat /etc/nix/nix.conf | grep sand
sandbox = false
sandbox-fallback = false
extra-sandbox-paths =
```

and yet I can reproduce the failure.
