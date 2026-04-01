From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 01 Apr 2026 05:21:23 +0000
Message-ID: <500271.c4167535766@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4167535766
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m really interested in reverting the change that made the dovecot module load plugins from systemPackages – it was a nonsensical change that just causes problems and solves none and I vehemently argued against it at the time it was merged. Guess this is another thing that can accidentally go wrong as a result.

If you revert to the previous option, in some cases will not be able to run Dovecot as a normal user.
https://github.com/NixOS/nixpkgs/issues/158182
https://github.com/NixOS/nixpkgs/issues/158182#issuecomment-2706681393

I wrote to the developers about the problem with loading additional modules, but nothing worked. Perhaps someone could explain this issue to the developers in more detail so we can fix it in Dovecot.
https://dovecot.org/mailman3/archives/list/dovecot@dovecot.org/thread/P5LEA7GX463F5VHWXNAFEX5Z25BOC2UJ/#5GPOPN2IP625BFQ53Z7CY3ULQ3WVO3N7
