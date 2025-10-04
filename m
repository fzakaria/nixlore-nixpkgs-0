From: "nrbray" <nrbray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Geary (GNOME): No message window, unable to read contents of email
Date: Sat, 04 Oct 2025 12:20:06 +0000
Message-ID: <448466.c3368177032@nixpkgs.nixlore.dev>
In-Reply-To: <448466@nixpkgs.nixlore.dev>
References: <448466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448466#issuecomment-3368177032
X-GitHub-Login: nrbray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the help - some progress, I got back a "working" geary in debug mode.  Steps:

geary --debug # from command line, no change, same behaviour, no errors on command line

GTK_DEBUG=interactive geary --debug # my messages came back! many debug messages on command line

> Does that happen for all e-mails or only some of them? Does clicking on a different e-mail and then back fix that?

Yes for all mails.

I have something to explore and will tinker with this while I continue to use Geary but have no GTK background at all.

The upstream comments are pointing to issues with WebKitGTK so I'll probably be limited to reporting here or in that thread what configurations work/don't work for me.
