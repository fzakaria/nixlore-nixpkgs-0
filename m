From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundler: 2.7.2 -> 4.0.4
Date: Sun, 18 Jan 2026 10:36:29 +0000
Message-ID: <474813.c3765151564@nixpkgs.nixlore.dev>
In-Reply-To: <474813@nixpkgs.nixlore.dev>
References: <474813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474813#issuecomment-3765151564
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am not sure why build log wasn't included by nixpkgs
```
error: Cannot build '/nix/store/np77qx2mn67czgzihmmih3fql35kxn4r-ruby-3.3.10.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/i0x9qh8cvmdc9cwpr2l5978a9brr81yg-ruby-3.3.10
         /nix/store/rnvy9hk4zkvnwgz1j8c3lxnf8yrw61l1-ruby-3.3.10-devdoc
       Last 25 log lines:
       > installing default gems from lib:   /nix/store/i0x9qh8cvmdc9cwpr2l5978a9brr81yg-ruby-3.3.10/lib/ruby/gems/3.3.0
       >                                     abbrev 0.1.2
       > /build/ruby-3.3.10/lib/fileutils.rb:1624:in `stat': No such file or directory @ rb_file_s_stat - /build/ruby-3.3.10/abbrev.rb (Errno::ENOENT)
       >    from /build/ruby-3.3.10/lib/fileutils.rb:1624:in `block in install'
       >     from /build/ruby-3.3.10/lib/fileutils.rb:2469:in `block in fu_each_src_dest'
       >    from /build/ruby-3.3.10/lib/fileutils.rb:2485:in `fu_each_src_dest0'
       >    from /build/ruby-3.3.10/lib/fileutils.rb:2467:in `fu_each_src_dest'
       >     from /build/ruby-3.3.10/lib/fileutils.rb:1623:in `install'
       >      from ./tool/rbinstall.rb:190:in `install'
       >       from ./tool/rbinstall.rb:881:in `block in extract_files'
       >        from ./tool/rbinstall.rb:876:in `each'
       >  from ./tool/rbinstall.rb:876:in `extract_files'
       >         from /build/ruby-3.3.10/lib/rubygems/installer.rb:818:in `extract_files'
       >        from /build/ruby-3.3.10/lib/rubygems/installer.rb:283:in `install'
       >      from ./tool/rbinstall.rb:942:in `block in install'
       >      from ./tool/rbinstall.rb:721:in `no_write'
       >      from ./tool/rbinstall.rb:942:in `install'
       >       from ./tool/rbinstall.rb:1050:in `block in install_default_gem'
       >         from ./tool/rbinstall.rb:1037:in `each'
       >         from ./tool/rbinstall.rb:1037:in `install_default_gem'
       >  from ./tool/rbinstall.rb:974:in `block in <main>'
       >       from ./tool/rbinstall.rb:1162:in `block in <main>'
       >      from ./tool/rbinstall.rb:1159:in `each'
       >         from ./tool/rbinstall.rb:1159:in `<main>'
       > make: *** [uncommon.mk:476: do-install-all] Error 1
       For full logs, run:
         nix log /nix/store/np77qx2mn67czgzihmmih3fql35kxn4r-ruby-3.3.10.drv
error: Cannot build '/nix/store/nilkmhhs5jnmah1zmxxg7qvjq5bqwl89-bundler-4.0.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/p0bw6wlpq3hxfznxaha9mqh3b9c502p2-bundler-4.0.4
error: Cannot build '/nix/store/j37d3bh14h1ilhnj8ilccfyvgxnxl5h2-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/68m3ami7ipjcn6ljqkmk62g1gf0309rd-review-shell

```
