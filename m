From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 19.0.4 -> 19.2.2
Date: Fri, 31 Jul 2026 15:10:33 +0000
Message-ID: <547674.r4829733172@nixpkgs.nixlore.dev>
In-Reply-To: <547674@nixpkgs.nixlore.dev>
References: <547674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547674#pullrequestreview-4829733172
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

gitlab-glaz fails for me: 

```
current directory: /nix/store/akwnwbys27kvm8hhzpbafw7xkzl8lxb7-ruby3.3-gitlab-glaz-0.0.3/lib/ruby/gems/3.3.0/gems/gitlab-glaz-0.0.3/ext/glaz
make DESTDIR\= sitearchdir\=./.gem.20260731-66-tozas8 sitelibdir\=./.gem.20260731-66-tozas8
generating target/release/libglaz.so (release)
cargo rustc  --manifest-path ./Cargo.toml --target-dir target --lib --profile release -- -C linker=gcc -L native=/nix/store/nxr4cjfm8d5x5rjg1mhf8ibv99vrxj0l-ruby-3.3.10/lib -C link-arg=-lm -l pthread
/bin/sh: cargo: not found
make: *** [Makefile:561: target/release/libglaz.so] Error 127

make failed, exit code 2
```
