From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: fix incorrectly using mkRenamedOptionModule in submodule
Date: Fri, 17 Jul 2026 16:51:58 +0000
Message-ID: <512107.c5005503056@nixpkgs.nixlore.dev>
In-Reply-To: <512107@nixpkgs.nixlore.dev>
References: <512107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512107#issuecomment-5005503056
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the right course of action here is. It does seem it was indeed working and now we broke a bunch of people's configs. We could just revert this change and investigate further?

That said it has been 3 months, so if people were bothered they likely switched. On that note we could add it to the release notes for visibility.
