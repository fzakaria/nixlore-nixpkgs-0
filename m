From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minecraft: game doesn't launch after #114134
Date: Mon, 01 Mar 2021 17:01:36 +0000
Message-ID: <114732.c788109079@nixpkgs.nixlore.dev>
In-Reply-To: <114732@nixpkgs.nixlore.dev>
References: <114732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114732#issuecomment-788109079
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The launcher downloads its own JRE into `~/.minecraft/runtime/jre-legacy/linux/jre-legacy`. Maybe that is the issue. Let's revert the launcher commit for now and investigate further.
