From: "fluiderson" <fluiderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.resolved: incorrectly generates the configuration file
Date: Sun, 25 Jan 2026 20:16:52 +0000
Message-ID: <480964.c3797178158@nixpkgs.nixlore.dev>
In-Reply-To: <480964@nixpkgs.nixlore.dev>
References: <480964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480964#issuecomment-3797178158
X-GitHub-Login: fluiderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it seems like https://github.com/NixOS/nixpkgs/pull/480872 didn't fix my issue.

My current system metadata:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4-lqx1, NixOS, 26.05 (Yarara), 26.05pre933481.c5296fdd05cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xzqdqkxbvaspqpv6pp5839bjdnnphvga-nixos/nixos`
```

I'm getting the same result for the same configuration example. Did someone try to reproduce it? Maybe there's something wrong with my machine.
