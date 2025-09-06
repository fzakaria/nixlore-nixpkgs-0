From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Prevent accidentally removing attrs without alias
Date: Sat, 06 Sep 2025 10:21:45 +0000
Message-ID: <440457.c3261769125@nixpkgs.nixlore.dev>
In-Reply-To: <440457@nixpkgs.nixlore.dev>
References: <440457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440457#issuecomment-3261769125
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do wonder whether this might be best implemented in `nixpkgs-vet`.

Yes, I think so, especially if we make the way that aliases are represented in `aliases.nix` more regular. 

I've filed https://github.com/NixOS/nixpkgs-vet/issues/175 for this issue.

We (I) need to do a release of nixpkgs-vet soon; it's been rotting a little bit instead of getting regular attention.
