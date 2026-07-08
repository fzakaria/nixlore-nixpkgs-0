From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.skim: 0.28.0 -> 0.29.0
Date: Wed, 08 Jul 2026 01:08:54 +0000
Message-ID: <538763.c4910465006@nixpkgs.nixlore.dev>
In-Reply-To: <538763@nixpkgs.nixlore.dev>
References: <538763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538763#issuecomment-4910465006
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aftix The 0.29.0 version of this plugin compiles for Nushell 0.114 and can't be loaded into current Nixpkgs version of Nushell (0.113.1):

```
Error: nu::shell::plugin_failed_to_load

  × Plugin failed to load: Plugin `skim` is compiled for nushell version
  │ 0.114.0, which is not compatible with version 0.113.1
```

This also brokes my Home Manager config too.

There's currently no other PRs I've known to bump Nushell to 0.114 in Nixpkgs AFAIK
