From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dovecot: init at 2.4.2, nixos/dovecot: support 2.4
Date: Tue, 03 Mar 2026 21:24:44 +0000
Message-ID: <488676.c3993625391@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676#issuecomment-3993625391
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First steps, checked out this branch and started testing.

```
dovecot-pre-start[1143]: doveconf: Fatal: Error in configuration file /etc/dovecot/dovecot.conf line 65: imapsieve_mailbox1_before: Unknown setting: imapsieve_mailbox1_before
```

I think we need to update the `IMAPSieveMailboxSettings` for 2.4, too.
