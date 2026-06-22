From: "slayernominee" <slayernominee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] brave,brave-beta,brave-nightly,brave-origin-beta,brave-origin-nightly: share builder, init 1.90.114, 1.91.111, 1.91.110, 1.91.111
Date: Mon, 22 Jun 2026 16:38:57 +0000
Message-ID: <513143.c4770643906@nixpkgs.nixlore.dev>
In-Reply-To: <513143@nixpkgs.nixlore.dev>
References: <513143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513143#issuecomment-4770643906
X-GitHub-Login: slayernominee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I doubt we can keep up with the rapid pace of nightly/beta updates here in nixpkgs. It’s probably better to keep these kinds of packages in a separate flake/repository.

Might be true, but ig often its not that important to get every night / beta build, but users often just want to see some coming features. So updating them each time with the standard package seems kinda reasonable to me. (meaning you get 1 version ahead with beta and 2 with nightly (based on the current brave gh release page)).

And in regards of security, I doubt the security would be lacking this way, as if there is a critical fix, it will be backported to the stable version right away, meaning if you do the updates on every stable release, the security of beta and nightly would be similarly guaranteed (letting them jump to their respective newest release).
