From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot_2_3: mark insecure
Date: Fri, 20 Nov 2026 18:44:39 +0000
Message-ID: <590955.c7047778486@nixpkgs.nixlore.dev>
In-Reply-To: <590955@nixpkgs.nixlore.dev>
References: <590955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590955#issuecomment-7047778486
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: the [mailing list announcement from 2025-05-12](https://dovecot.org/mailman3/archives/list/dovecot-news@dovecot.org/thread/3P45L76DOC3NKUNSSPIXQNKINGOCYH5K/) said:
> 2. For Dovecot CE 2.3 we will provide critical security bug fixes.

But https://dovecot.org/download/eol says:
> Dovecot CE 2.3 is End of Life as of 12 May 2025.
> Dovecot CE 2.3 no longer receives security patches or bug fixes.
> We strongly recommend upgrading to Dovecot CE 2.4 as soon as possible.
> Extended support for Dovecot 2.3 is available in Dovecot Pro.

And there was indeed no further release.

Separately, Debian has its own backports for the critical security fixes,
but we don't use those currently either.
