From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lmstudio: fails to build on aarch64-darwin
Date: Sat, 04 Jul 2026 09:11:02 +0000
Message-ID: <537765.c4881419038@nixpkgs.nixlore.dev>
In-Reply-To: <537765@nixpkgs.nixlore.dev>
References: <537765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537765#issuecomment-4881419038
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

researched a little bit and found a potentially better alternative: I saw that 7-Zip can, in fact, unpack .dmg, so no reason to relax sandboxing in that case

Hope to test it and make a PR this weekend
