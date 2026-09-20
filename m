From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: fix auto_connect failures
Date: Sun, 20 Sep 2026 20:11:30 +0000
Message-ID: <564824.c5752358676@nixpkgs.nixlore.dev>
In-Reply-To: <564824@nixpkgs.nixlore.dev>
References: <564824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564824#issuecomment-5752358676
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I previously tested the changes by rebooting the machine and seeing if `auto_connect` works (and it did), but I was reading the logs today and still managed to find `Failed to load bundled relays: Failed to open relay cache file`. Now I am doubting my sanity and wondering if upstream had changed the connection logic such that `auto_connect` works despite missing relay list, and if the environment variable was, at all, being applied properly.
