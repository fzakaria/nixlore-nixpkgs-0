From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add rust opt-in
Date: Fri, 02 Jan 2026 21:45:52 +0000
Message-ID: <476300.r3623933305@nixpkgs.nixlore.dev>
In-Reply-To: <476300@nixpkgs.nixlore.dev>
References: <476300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476300#pullrequestreview-3623933305
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm game to do what mercurial does and turn it on in Linux:

https://github.com/NixOS/nixpkgs/blob/9cd416888892290afba1e79b00e6a386698dae66/pkgs/by-name/me/mercurial/package.nix#L10

But we should merge this first, *and* there's likely some odd bootstrap stuff that would be needed for that on-by-default.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
