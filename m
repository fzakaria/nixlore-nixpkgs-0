From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_3_5: disable afalg engine
Date: Mon, 26 Oct 2026 12:36:02 +0000
Message-ID: <579040.c6416143346@nixpkgs.nixlore.dev>
In-Reply-To: <579040@nixpkgs.nixlore.dev>
References: <579040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579040#issuecomment-6416143346
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, i completely missed that we did that already for aarch64-linux. makes sense to me, applied. thanks!

(i was initially worried about breakage when i saw your comment, but the fact that this is already a niche api, broken on some configurations (kernel 7.3+ or restricted crypto user api), and was disabled on our of our two major linux platforms gives me enough confidence that that's unlikely to be a problem.)
