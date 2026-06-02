From: "Yakkhini" <Yakkhini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clash-verge: relax `checkReversePath` in TUN mode
Date: Tue, 02 Jun 2026 02:42:25 +0000
Message-ID: <517118.c4598249361@nixpkgs.nixlore.dev>
In-Reply-To: <517118@nixpkgs.nixlore.dev>
References: <517118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517118#issuecomment-4598249361
X-GitHub-Login: Yakkhini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa @Prince213 I changed the `tunMode`  to `mkEnableOption` and decided to use assertion, since the TUN mode is indeed unusable at most time in strict mode. Does it looks good to you?
