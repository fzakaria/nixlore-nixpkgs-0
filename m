From: "MadeInShineA" <MadeInShineA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid using `default.target` in typical system-level systemd unit
Date: Sat, 07 Mar 2026 15:42:52 +0000
Message-ID: <495691.c4016733361@nixpkgs.nixlore.dev>
In-Reply-To: <495691@nixpkgs.nixlore.dev>
References: <495691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495691#issuecomment-4016733361
X-GitHub-Login: MadeInShineA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm starting to work on this!

I'm a bit confused about how to chose the correct option between `multi-user.target` and `graphical.target` and mostly how to test that I chose the right option.

As I understood, the previous use of `default.target` was linking to either of the option depending of the need graphics or not. Therefore I would assume that `graphical.target` should be used when there is a need for graphics, and otherwise `multi-user.target`should be used ? 

Which test / procedure should I run to make sure I chose the correct value ? 

Also should I make 1 pr for all the mentioned modules, or 1 pr per module ? What's usually the go to here ?


Sorry it's my first time trying to contribute to nixpkgs...

Thanks!!
