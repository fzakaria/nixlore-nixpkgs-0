From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: crash on startup
Date: Tue, 02 Jun 2026 22:45:06 +0000
Message-ID: <526825.c4607585627@nixpkgs.nixlore.dev>
In-Reply-To: <526825@nixpkgs.nixlore.dev>
References: <526825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526825#issuecomment-4607585627
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I forgot to `.override` `qttools` and it works for me now :). Here's a short term PR:

-  https://github.com/NixOS/nixpkgs/pull/527324

And for the long term:

- https://github.com/NixOS/nixpkgs/pull/527323
