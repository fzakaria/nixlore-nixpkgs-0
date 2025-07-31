From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.05] Python supabase
Date: Thu, 31 Jul 2025 15:50:16 +0000
Message-ID: <429864.c3140478360@nixpkgs.nixlore.dev>
In-Reply-To: <429864@nixpkgs.nixlore.dev>
References: <429864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429864#issuecomment-3140478360
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the PR eval is failing due to this error : 
```nix
'lib.customisation.callPackageWith: Function called without required argument "postgrest-py" at /nix/store/j9hniammmzi52waqqaak7a9gajzw24ds-source/pkgs/development/python-modules/supabase/default.nix:7'
```

But I'm clueless as to why it is happening on the backport (probably something that has changed between stable and unstable related to the callPackageWith function)
