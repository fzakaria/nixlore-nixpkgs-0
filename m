From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hue-cli: update json dependency
Date: Thu, 11 Dec 2025 07:42:11 +0000
Message-ID: <467337.r3566127229@nixpkgs.nixlore.dev>
In-Reply-To: <467337@nixpkgs.nixlore.dev>
References: <467337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467337#pullrequestreview-3566127229
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Broken on start but this is not introduced by this change, let's merge.
```
/nix/store/asxkvrzwh477kjjwr79wrxy3q0iik5d1-ruby3.3-hue-lib-0.7.4/lib/ruby/gems/3.3.0/gems/hue-lib-0.7.4/lib/hue/colors.rb:4: warning: matrix was loaded from the standard library, but is not part of the default gems starting from Ruby 3.1.0.
You can add matrix to your Gemfile or gemspec to silence this warning.
/nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `require': cannot load such file -- matrix (LoadError)
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467337`
Commit: `1ad048fee305282fc177de2bb825fb65283de0cf`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hue-cli

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
