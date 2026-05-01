From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box64: 0.4.0 -> 0.4.3-1
Date: Fri, 01 May 2026 18:54:40 +0000
Message-ID: <515564.c4361054637@nixpkgs.nixlore.dev>
In-Reply-To: <515564@nixpkgs.nixlore.dev>
References: <515564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515564#issuecomment-4361054637
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tags go against upstream's previously established release versioning scheme (even numbers only), and have neither an entry in the `Releases` section of their repo, nor a blog post announcing their release on their website. So I've considered them as beta releases so far, and told the package's update script to ignore them.

https://github.com/NixOS/nixpkgs/pull/499848
https://github.com/NixOS/nixpkgs/blob/430ebc6c073f40c4e4d7d66c39edd2ef8c933333/pkgs/applications/emulators/box64/default.nix#L91-L94

But bump to 0.4.2 should be fine, if you could adjust the PR please.
