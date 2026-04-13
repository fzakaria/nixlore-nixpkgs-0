From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Mon, 13 Apr 2026 08:40:35 +0000
Message-ID: <500271.c4235023744@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4235023744
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-unstable` won't eval because of this merge.  The channel blocker `nixosTests.gitlab.gitlab` fails to evaluate with
```
error: attribute 'dovecot_config_version' missing
```

You can reproduce that e.g. by `nix-instantiate -A nixosTests.gitlab.gitlab`
