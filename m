From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_3: 3.3.8 -> 3.3.9
Date: Wed, 24 Sep 2025 13:37:14 +0000
Message-ID: <434918.c3328498418@nixpkgs.nixlore.dev>
In-Reply-To: <434918@nixpkgs.nixlore.dev>
References: <434918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434918#issuecomment-3328498418
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started getting errors after this ruby update. I'm not sure why it's still linking to 3.3.8 so files yet:
```
$ irb
<internal:/nix/store/mp4rpz283gw3abvxyb4lbh4vp9pmayp2-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:139:in `require': linked to incompatible /nix/store/xz4msjk94m7r5kn7fpi186w0vn9lm839-ruby-3.3.8/lib/libruby-3.3.8.so.3.3 - /home/zimbatm/.local/share/gem/ruby/3.3.0/gems/io-console-0.8.1/lib/io/console.so (LoadError)
        from <internal:/nix/store/mp4rpz283gw3abvxyb4lbh4vp9pmayp2-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:139:in `require'
        from /home/zimbatm/.local/share/gem/ruby/3.3.0/gems/reline-0.6.2/lib/reline.rb:1:in `<top (required)>'
        from <internal:/nix/store/mp4rpz283gw3abvxyb4lbh4vp9pmayp2-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:139:in `require'
        from <internal:/nix/store/mp4rpz283gw3abvxyb4lbh4vp9pmayp2-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:139:in `require'
        from /nix/store/mp4rpz283gw3abvxyb4lbh4vp9pmayp2-ruby-3.3.9/lib/ruby/3.3.0/irb.rb:9:in `<top (required)>'
        from <internal:/nix/store/mp4rpz283gw3abvxyb4lbh4vp9pmayp2-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:139:in `require'
        from <internal:/nix/store/mp4rpz283gw3abvxyb4lbh4vp9pmayp2-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:139:in `require'
        from /nix/store/mp4rpz283gw3abvxyb4lbh4vp9pmayp2-ruby-3.3.9/lib/ruby/gems/3.3.0/gems/irb-1.13.1/exe/irb:7:in `<top (required)>'
        from /nix/store/mp4rpz283gw3abvxyb4lbh4vp9pmayp2-ruby-3.3.9/lib/ruby/3.3.0/rubygems.rb:319:in `load'
        from /nix/store/mp4rpz283gw3abvxyb4lbh4vp9pmayp2-ruby-3.3.9/lib/ruby/3.3.0/rubygems.rb:319:in `activate_and_load_bin_path'
        from /etc/profiles/per-user/zimbatm/bin/irb:25:in `<main>'

```
