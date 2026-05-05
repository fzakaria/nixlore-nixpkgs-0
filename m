From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaction: 2.3.0 -> 2.3.1; reaction-plugin-nftables: init
Date: Tue, 05 May 2026 23:05:07 +0000
Message-ID: <516622.c4383786426@nixpkgs.nixlore.dev>
In-Reply-To: <516622@nixpkgs.nixlore.dev>
References: <516622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516622#issuecomment-4383786426
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Looking at perf top it's doing lots of work in libnftables.so.1.1.0 in `set_overlap`.~~ That was a bad snapshot ig.

My reaction.db is also 582M in size right now. :zany_face: 

The memory usage is in the main reaction process, not the plugin.
