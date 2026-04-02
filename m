From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.transformers-rb: init at 0.1.7
Date: Thu, 02 Apr 2026 20:27:24 +0000
Message-ID: <505779.rc3030213794@nixpkgs.nixlore.dev>
In-Reply-To: <505779.patch.a937915ccb45@nixpkgs.nixlore.dev>
References: <505779@nixpkgs.nixlore.dev> <505779.patch.a937915ccb45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505779#discussion_r3030213794
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix

The comment title should also be changed to satisfy the [package commit conventions](https://github.com/NixOS/nixpkgs/blob/0454bdcc513759c9f989bd66a17ad043fdf4d99d/pkgs/README.md#commit-conventions):

```diff
- rubyPackages.transformers-rb init at 0.1.7
+ rubyPackages.transformers-rb: init at 0.1.7
```

**PS:** it would probably be better to split the ruby package updates and the introduction of `transformers-rb` into separate commits, which would make reviewing easier. As the [general conventions](https://github.com/NixOS/nixpkgs/blob/0454bdcc513759c9f989bd66a17ad043fdf4d99d/CONTRIBUTING.md#commit-conventions) put it:

> Create one commit for each logical unit.
