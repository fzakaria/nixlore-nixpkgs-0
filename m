From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dovecot: init at 2.4.2, nixos/dovecot: support 2.4
Date: Sun, 08 Mar 2026 14:33:59 +0000
Message-ID: <488676.c4019154686@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676#issuecomment-4019154686
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TIL [dovecot.org/upgrader](https://dovecot.org/upgrader/)

Sadly this won't help with imapsieve:
```
# Warnings during conversion:
# - <memory>:1: no converter for 'imapsieve_mailbox1_name'
# - <memory>:2: no converter for 'imapsieve_mailbox1_from'
# - <memory>:3: no converter for 'imapsieve_mailbox1_causes'
# - <memory>:4: no converter for 'imapsieve_mailbox1_before'
# - <memory>:5: no converter for 'imapsieve_mailbox1_after'
```
