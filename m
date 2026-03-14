From: "ali2027007-create" <ali2027007-create@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dovecot: init at 2.4.2, nixos/dovecot: support 2.4
Date: Sat, 14 Mar 2026 13:53:37 +0000
Message-ID: <488676.c4060588266@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676#issuecomment-4060588266
X-GitHub-Login: ali2027007-create
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

في سبت، 14 مارس، 2026 في 3:37 م، كتب Martin Weinelt <
***@***.***>:

> *mweinelt* left a comment (NixOS/nixpkgs#488676)
> <https://github.com/NixOS/nixpkgs/pull/488676#issuecomment-4060487657>
>
> Then I have this sieve after script that causes: sieve_after: Unknown
> setting: sieve_after.
>
>       sieve = {
>         scripts.after = builtins.toFile "spam.sieve" ''          require "fileinto";          if header :is "X-Spam" "Yes" {              fileinto "${junkMailboxName}";              stop;          }        '';
>      };
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/488676#issuecomment-4060487657>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/B73G3SLPZBLEDIUIQYIVEIT4QVHAHAVCNFSM6AAAAACUOVZQKGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHM2DANRQGQ4DONRVG4>
> .
> You are receiving this because you are subscribed to this thread.Message
> ID: ***@***.***>
>
