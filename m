From: "r3dl3g" <r3dl3g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jameica: Migration Issues with plugin "hibiscus" from 2.10 to 2.12
Date: Wed, 10 Dec 2025 15:30:53 +0000
Message-ID: <469580.c3637652280@nixpkgs.nixlore.dev>
In-Reply-To: <469580@nixpkgs.nixlore.dev>
References: <469580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469580#issuecomment-3637652280
X-GitHub-Login: r3dl3g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume you are on H2 DB (file), too
To be honest, I don't know. :-)
But I assume yes, because I have a "hibiscus.mv.db" file at /.local/share/jameica/hibiscus/**h2db**/
It was changed some hours ago (as I tested it) and the file starts with "**H2encrypt**".

I took a look at the log files, but couldn't find any indication of a database migration there.
I therefore suspect an incompatibility in the database driver.

In my logs there are this hints:
[de.willuhn.jameica.hbci.server.DBSupportH2Impl.<init>] h2 version: 1.4.199
Maybe this helps you.

But I have no deeper knowledge inside H2 DB or even jameica or hibiscus. Sorry.
