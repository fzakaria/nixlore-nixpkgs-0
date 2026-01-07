From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ws-butler: avoid `fetchFromSavannah`
Date: Wed, 07 Jan 2026 21:20:41 +0000
Message-ID: <477666.c3720861385@nixpkgs.nixlore.dev>
In-Reply-To: <477666@nixpkgs.nixlore.dev>
References: <477666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477666#issuecomment-3720861385
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we remove fetchFromSavannah altogether?

(I wanted to comment on this previously but forgot 😅)

> Currently it is still usable

The situation has changed: savannah disabled their cgit snapshot service for many (all?) repos about a month ago.  (related https://github.com/nix-community/emacs-overlay/pull/524)  So I would not say it is usable as is currently.  As a result, now I think we should remove it.
