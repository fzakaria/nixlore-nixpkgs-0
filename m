From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: add patch reverting problematic commit from upstream
Date: Mon, 04 May 2026 20:54:40 +0000
Message-ID: <514839.c4374414312@nixpkgs.nixlore.dev>
In-Reply-To: <514839@nixpkgs.nixlore.dev>
References: <514839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514839#issuecomment-4374414312
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the state of things is currently so bad (`groff -Tascii -Wall -man configuration.nix.5` takes _over a minute_ for me on unstable at the moment, more than a 30x regression), could we take the pragmatic approach of merging this for now, and thinking about a better solution later?
