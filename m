From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] github-linguist: use dependency nokogiri with patched libxml2
Date: Fri, 12 Dec 2025 13:55:29 +0000
Message-ID: <470052.r3571919491@nixpkgs.nixlore.dev>
In-Reply-To: <470052@nixpkgs.nixlore.dev>
References: <470052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470052#pullrequestreview-3571919491
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Will look into this later:
```
% /nix/store/y1s5y1l3h0r4r2ghpr4b1acv86b6s3jl-github-linguist-9.1.0/bin/github-linguist ~/nix
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
<internal:/nix/store/qy9dnf05gnwgf4n786ahgga5cdk4kl2s-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:136:in `require': linked to incompatible /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/libruby-3.3.10.so.3.3 - /home/m/.local/share/gem/ruby/3.3.0/gems/json-2.17.1/lib/json/ext/parser.so (LoadError)
        from <internal:/nix/store/qy9dnf05gnwgf4n786ahgga5cdk4kl2s-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:136:in `require'
        from /home/m/.local/share/gem/ruby/3.3.0/gems/json-2.17.1/lib/json/ext.rb:31:in `<module:Ext>'
        from /home/m/.local/share/gem/ruby/3.3.0/gems/json-2.17.1/lib/json/ext.rb:8:in `<module:JSON>'
        from /home/m/.local/share/gem/ruby/3.3.0/gems/json-2.17.1/lib/json/ext.rb:5:in `<top (required)>'
        from <internal:/nix/store/qy9dnf05gnwgf4n786ahgga5cdk4kl2s-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:136:in `require'
        from <internal:/nix/store/qy9dnf05gnwgf4n786ahgga5cdk4kl2s-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:136:in `require'
        from /home/m/.local/share/gem/ruby/3.3.0/gems/json-2.17.1/lib/json.rb:641:in `<module:JSON>'
        from /home/m/.local/share/gem/ruby/3.3.0/gems/json-2.17.1/lib/json.rb:639:in `<top (required)>'
        from <internal:/nix/store/qy9dnf05gnwgf4n786ahgga5cdk4kl2s-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:136:in `require'
        from <internal:/nix/store/qy9dnf05gnwgf4n786ahgga5cdk4kl2s-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:136:in `require'
        from /nix/store/y1s5y1l3h0r4r2ghpr4b1acv86b6s3jl-github-linguist-9.1.0/lib/ruby/gems/3.3.0/gems/github-linguist-9.1.0/bin/github-linguist:7:in `<top (required)>'
        from /nix/store/y1s5y1l3h0r4r2ghpr4b1acv86b6s3jl-github-linguist-9.1.0/bin/.github-linguist-wrapped:18:in `load'
        from /nix/store/y1s5y1l3h0r4r2ghpr4b1acv86b6s3jl-github-linguist-9.1.0/bin/.github-linguist-wrapped:18:in `<main>'
```
