From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/image/repart: nondeterminstic 2/5 of the time
Date: Fri, 03 Jul 2026 19:08:38 +0000
Message-ID: <537940.c4878828682@nixpkgs.nixlore.dev>
In-Reply-To: <537940@nixpkgs.nixlore.dev>
References: <537940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537940#issuecomment-4878828682
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appreciate the help!

I’m a bit perplexed as to why vfat is the (only?) issue here, since the ext4 UUIDs still look to be different in these nondeterministic cases. (That is, there are at least two nondeterminisms at the moment.)
