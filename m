From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: adjust method of loading prettier plugins
Date: Wed, 26 Aug 2026 02:06:02 +0000
Message-ID: <551820.c5419594607@nixpkgs.nixlore.dev>
In-Reply-To: <551820@nixpkgs.nixlore.dev>
References: <551820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551820#issuecomment-5419594607
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So long as double loading doesn't cause issues, and migrating to whatever the always-on option of listing plugins is easy, I've no preference on what it's called.  Because my usage with Vim is beyond what most normal users are going to do ;-]

I'll agree that name and documentation should be explicit for new users of the package/plugins via Nix

And for any existing users (and my future forgetful self) it might be a kindness to add a `lib.warn` of things changing
