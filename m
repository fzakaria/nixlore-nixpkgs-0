From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Mon, 13 Apr 2026 09:54:56 +0000
Message-ID: <500271.c4235487725@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4235487725
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem with `nixosTests.alps` and probably some others, though some probably are not be channel blockers.  I suggest checking files
```
nixos/tests/alps.nix
nixos/tests/discourse.nix
nixos/tests/dovecot.nix
nixos/tests/gitlab/gitlab.nix
nixos/tests/opensmtpd-rspamd.nix
nixos/tests/opensmtpd.nix
nixos/tests/parsedmarc/default.nix
nixos/tests/prometheus-exporters.nix
nixos/tests/rss2email.nix
```
