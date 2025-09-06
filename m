From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxinator: 3.3.3 -> 3.3.5
Date: Sat, 06 Sep 2025 15:35:03 +0000
Message-ID: <440599.r3193084101@nixpkgs.nixlore.dev>
In-Reply-To: <440599@nixpkgs.nixlore.dev>
References: <440599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440599#pullrequestreview-3193084101
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
nix-shell:~/.cache/nixpkgs-review/pr-440599]$ ./results/tmuxinator-x86_64-linux/bin/tmuxinator 
/nix/store/ll92wwam2q5xr77p8zg6rqyh6xiqxdkf-ruby-3.3.8/lib/ruby/3.3.0/rubygems/specification.rb:1421:in `block in activate_dependencies': Could not find 'thor' (~> 1.4.0) among 90 total gem(s) (Gem::MissingSpecError)
Checked in 'GEM_PATH=/nix/store/l5ais7vk3rxqax42w4b30zp07fkmqjgs-tmuxinator-3.3.5/lib/ruby/gems/3.3.0:/nix/store/yrd87vmagip4csa5him2gpfgjxqcaan1-ruby3.3.8-erubi-1.13.0/lib/ruby/gems/3.3.0:/nix/store/xl4ls605wq9m46xm926jqss97dgh3sc1-ruby3.3.8-thor-1.3.2/lib/ruby/gems/3.3.0:/nix/store/n5r7lyazkadm8x7gj3c42hnwrw2zi8fk-ruby3.3.8-xdg-2.2.5/lib/ruby/gems/3.3.0:/nix/store/ll92wwam2q5xr77p8zg6rqyh6xiqxdkf-ruby-3.3.8/lib/ruby/gems/3.3.0:/home/self/.local/share/gem/ruby/3.3.0' at: /nix/store/l5ais7vk3rxqax42w4b30zp07fkmqjgs-tmuxinator-3.3.5/lib/ruby/gems/3.3.0/specifications/tmuxinator-3.3.5.gemspec, execute `gem env` for more information
        from /nix/store/ll92wwam2q5xr77p8zg6rqyh6xiqxdkf-ruby-3.3.8/lib/ruby/3.3.0/rubygems/specification.rb:1407:in `each'
        from /nix/store/ll92wwam2q5xr77p8zg6rqyh6xiqxdkf-ruby-3.3.8/lib/ruby/3.3.0/rubygems/specification.rb:1407:in `activate_dependencies'
        from /nix/store/ll92wwam2q5xr77p8zg6rqyh6xiqxdkf-ruby-3.3.8/lib/ruby/3.3.0/rubygems/specification.rb:1389:in `activate'
        from /nix/store/ll92wwam2q5xr77p8zg6rqyh6xiqxdkf-ruby-3.3.8/lib/ruby/3.3.0/rubygems.rb:255:in `block in find_and_activate_spec_for_exe'
        from /nix/store/ll92wwam2q5xr77p8zg6rqyh6xiqxdkf-ruby-3.3.8/lib/ruby/3.3.0/rubygems.rb:254:in `synchronize'
        from /nix/store/ll92wwam2q5xr77p8zg6rqyh6xiqxdkf-ruby-3.3.8/lib/ruby/3.3.0/rubygems.rb:254:in `find_and_activate_spec_for_exe'
        from /nix/store/ll92wwam2q5xr77p8zg6rqyh6xiqxdkf-ruby-3.3.8/lib/ruby/3.3.0/rubygems.rb:334:in `activate_bin_path'
        from ./results/tmuxinator-x86_64-linux/bin/tmuxinator:18:in `<main>'
```
