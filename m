From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaction: 2.3.0 -> 2.3.1; reaction-plugin-nftables: init
Date: Tue, 05 May 2026 23:07:16 +0000
Message-ID: <516622.c4383794762@nixpkgs.nixlore.dev>
In-Reply-To: <516622@nixpkgs.nixlore.dev>
References: <516622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516622#issuecomment-4383794762
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Waow, how much bans do you have for a DB that big? :exploding_head: 

Very strange that the main reaction process uses as much memory.
On a server with 5k bans and using the ipset plugin, reaction uses 70MB.
There is definitely something to investigate.

Maybe moving this discussion to Matrix #reaction-dev-en:club1.fr would be more appropriate?

Quickly count bans: `sudo reaction show | grep 2026- | wc -l`
