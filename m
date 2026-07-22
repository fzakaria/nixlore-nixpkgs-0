From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ld64 workaround reverts
Date: Wed, 22 Jul 2026 13:48:49 +0000
Message-ID: <544048.c5046763427@nixpkgs.nixlore.dev>
In-Reply-To: <544048@nixpkgs.nixlore.dev>
References: <544048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544048#issuecomment-5046763427
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what's the context for this?

see #536365. an important flag was disabled for ld64 on accident, causing ld64 to crash sometimes. until a fix could be shipped via staging, a bunch of packages temporarily switched to linking with lld. this is reverting that now that that fix has made its way back to master.
