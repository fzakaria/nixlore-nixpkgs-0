From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wolfssl: drop
Date: Mon, 30 Mar 2026 09:30:30 +0000
Message-ID: <504471.c4153577839@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4153577839
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jeez. I did not see them switching and don't think that is legally okay, but I am not a lawyer. The licensing exceptions... What a mess.

HAProxy is GPL 2 or later, so it should be fine for that. WolfSSL has better performance and footprint compared to OpenSSL in my testing and since I use it and don't consider the maintainance burden on the HAProxy packaging side very high, I'd like to keep it, at least while it stays that way.
