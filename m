From: "Rixxc" <Rixxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/calibre-web: harden service
Date: Tue, 03 Mar 2026 11:22:14 +0000
Message-ID: <491858.c3990361470@nixpkgs.nixlore.dev>
In-Reply-To: <491858@nixpkgs.nixlore.dev>
References: <491858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491858#issuecomment-3990361470
X-GitHub-Login: Rixxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry for that. I tested the changes, but must have missed that. In my config I did not set the calibreLibrary Path and therefore it lives in the writable StateDirectory. I'll create a new PR to fix this right away.
