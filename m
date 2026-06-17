From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wargus: provide interface for supplying game assets
Date: Wed, 17 Jun 2026 20:23:14 +0000
Message-ID: <532473.c4734946539@nixpkgs.nixlore.dev>
In-Reply-To: <532473@nixpkgs.nixlore.dev>
References: <532473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532473#issuecomment-4734946539
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed CI! We can't use an assert for this without errors, so I've just used a `requireFile` to transmit the message for us in a way that behaves. Based on #521042, the assets were already not going to work, so I think this is acceptable, albeit sort of a weird way to write this.
