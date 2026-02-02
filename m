From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: 0.20.0 -> 0.21.0
Date: Mon, 02 Feb 2026 10:30:14 +0000
Message-ID: <481677.c3834278225@nixpkgs.nixlore.dev>
In-Reply-To: <481677@nixpkgs.nixlore.dev>
References: <481677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481677#issuecomment-3834278225
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @iedame Just a question, what's the reason for the backport? I thought we use the latest release always for normal package updates.

I noticed bolt-launcher wasn't backported previously. However, since it is a launcher for an online game and these recent minor updates include critical security fixes for CEF, I have decided to backport these changes to the stable branch.
