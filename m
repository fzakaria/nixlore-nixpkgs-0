From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_gfx: 1.0.4 -> 1.1.0
Date: Thu, 03 Dec 2026 16:16:47 +0000
Message-ID: <588995.r6173640922@nixpkgs.nixlore.dev>
In-Reply-To: <588995@nixpkgs.nixlore.dev>
References: <588995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588995#pullrequestreview-6173640922
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The github maintainer seems to be the same person that we already had on file for this package? The homepage url is the same as the repo owner name and recent posts there point to that github repo so as far as I can tell that would be considered the new canonical location.

I'm not a fan of the sloppening that's going on there either but given the current nixpkgs policies it feels hard to justify dropping the package just yet, as long as its dependents aren't themselves slated for removal. As such I'm in favour of modernizing and cmake-ifying the derivation.

Reviewed-by: jansol <jansol@users.noreply.github.com>
