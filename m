From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: use system openssl
Date: Sat, 07 Nov 2026 00:39:02 +0000
Message-ID: <559744.c6699722618@nixpkgs.nixlore.dev>
In-Reply-To: <559744@nixpkgs.nixlore.dev>
References: <559744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559744#issuecomment-6699722618
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with #537108, we now force this variable as part of the cargo setup hook, so this shouldn't regress again.
