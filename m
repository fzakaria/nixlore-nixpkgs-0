From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: reject unprivileged container runs early (plus docs)
Date: Sat, 17 Oct 2026 16:51:44 +0000
Message-ID: <575323.c6237022292@nixpkgs.nixlore.dev>
In-Reply-To: <575323@nixpkgs.nixlore.dev>
References: <575323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575323#issuecomment-6237022292
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate the improved documentation.

REgarding the assertion, i feel the one we already have is good enough (it is very clear on containers requiring root rights). So an additional is redundant but does not really provide more information.
Also, if we have a fix at some point in the nspawn profile then we would not need to update the driver assertion.
