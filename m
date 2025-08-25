From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate usages of `nix hash` to `nix-hash`
Date: Mon, 25 Aug 2025 16:26:28 +0000
Message-ID: <436570.c3220927166@nixpkgs.nixlore.dev>
In-Reply-To: <436570@nixpkgs.nixlore.dev>
References: <436570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436570#issuecomment-3220927166
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, https://github.com/NixOS/nixpkgs/issues/425551 is quite relevant, and the other issues you linked sketch out the problem also. I've subscribed to that issue. I think I now agree with you that using the ambient Nix is the only way to go in light of the Nix-in-Nix (or Lix-in-Lix or various version combinations outlined in those issues) problems.

I wish it were not so.
