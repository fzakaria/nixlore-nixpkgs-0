From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp3: 1.18.0 -> 1.19.0
Date: Mon, 09 Nov 2026 02:10:01 +0000
Message-ID: <582223.r5820896686@nixpkgs.nixlore.dev>
In-Reply-To: <582223@nixpkgs.nixlore.dev>
References: <582223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582223#pullrequestreview-5820896686
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built `nghttp3` and `nghttp3.tests` on x86_64-linux, aarch64-linux, and aarch64-darwin. seems to be fine all around. read through the upstream diff, don't anticipate any breakage. most notable thing seems to just be some better error handling.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
