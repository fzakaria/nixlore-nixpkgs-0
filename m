From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: disable recursive lookups for DNS01 propagation check
Date: Sun, 15 Nov 2026 14:12:23 +0000
Message-ID: <588219.c6895756359@nixpkgs.nixlore.dev>
In-Reply-To: <588219@nixpkgs.nixlore.dev>
References: <588219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588219#issuecomment-6895756359
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 things:

- Definitely need a release notes entry
- Can you add a rename module option declaration so that `dnsPropagationCheck` maps to `dnsAuthoritativePropagationCheck`?
