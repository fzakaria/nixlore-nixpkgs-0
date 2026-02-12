From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: fix linux build
Date: Thu, 12 Feb 2026 13:40:07 +0000
Message-ID: <485380.c3891033038@nixpkgs.nixlore.dev>
In-Reply-To: <485380@nixpkgs.nixlore.dev>
References: <485380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485380#issuecomment-3891033038
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but you should also not feel the need to fix that in this PR if it becomes more complicated

This happens on the last successful build from hydra:

```
$ nix shell nixpkgs/01b6809f7f9d#swift -c swift repl
/nix/store/r35zg3s9bvj3q2qg8csbzwgnjsizcm3z-swift-5.10.1/bin/lldb: error while loading shared libraries: libncursesw.so.6: cannot open shared object file: No such file or directory
```

I'd prefer to keep this for another PR, since it's not related to fixing the build.
