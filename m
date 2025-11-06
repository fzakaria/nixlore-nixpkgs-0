From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kitty on aarch64-darwin
Date: Thu, 06 Nov 2025 10:58:15 +0000
Message-ID: <448279.c3496570637@nixpkgs.nixlore.dev>
In-Reply-To: <448279@nixpkgs.nixlore.dev>
References: <448279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448279#issuecomment-3496570637
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this might be some sandbox leakage on my end. If I create `/etc/set-environment` it works fine.
