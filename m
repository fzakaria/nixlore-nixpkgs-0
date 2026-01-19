From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: unset QT_PLUGIN_PATH to avoid conflict between QT versions packaged by system & appimage
Date: Mon, 19 Jan 2026 19:17:02 +0000
Message-ID: <481707.c3769770765@nixpkgs.nixlore.dev>
In-Reply-To: <481707@nixpkgs.nixlore.dev>
References: <481707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481707#issuecomment-3769770765
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron I said this at the bottom of the PR, but I wasn't able to fully run `nixpkgs-review` due to the dead package links. But, it shouldn't affect building packages, and I tested the changes locally, and it seems to work fine.

> Yeah, we do this a few places in the tree already for very similar reasons:

Hm, should I remove those (for the appimage packages) now as they're no longer needed? (honestly skipped over it when I was looking 😅)
