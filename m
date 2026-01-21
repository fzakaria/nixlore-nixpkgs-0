From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 21 Jan 2026 13:27:39 +0000
Message-ID: <446307.c3778137803@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3778137803
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       >        error: attribute 'services' missing
       >        at /nix/store/25jw5lhkkc6flr1wfks2f5ifrnab11sw-source/nixos/modules/services/security/crowdsec.nix:8:9:
       >             7| let
       >             8|   cfg = config.services.crowdsec;
       >              |         ^
       >             9|   yaml = pkgs.formats.yaml { };
```
Why does the CI fail? `sudo nixos-rebuild` worked on my machine?

**EDIT:**
>        > Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.

If I understanding it correctly I would have to use `defaultText`.
