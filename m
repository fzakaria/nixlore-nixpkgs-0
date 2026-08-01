From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] redmine: Update rails to 7.2.3.2
Date: Sat, 01 Aug 2026 18:07:48 +0000
Message-ID: <547857.rc3696265602@nixpkgs.nixlore.dev>
In-Reply-To: <547857.rc3695754499@nixpkgs.nixlore.dev>
References: <547857@nixpkgs.nixlore.dev> <547857.rc3695754499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547857#discussion_r3696265602
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redmine/Gemfile.lock b/pkgs/by-name/re/redmine/Gemfile.lock

> None of this seems to have been updated?

Sorry, seems like I've only applied the patch but I forgot to update the local Gemfile. Fixed.

> And there's a lot of unrelated version bumps instead

That's intended. This happens when you run the update.sh script.
