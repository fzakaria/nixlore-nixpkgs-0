From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: add `enable` option
Date: Mon, 01 Jun 2026 17:54:01 +0000
Message-ID: <526690.c4595128643@nixpkgs.nixlore.dev>
In-Reply-To: <526690@nixpkgs.nixlore.dev>
References: <526690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526690#issuecomment-4595128643
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After another look and seeing what I've missed, wouldn't it make more sense to toggle `console.enable` depending on `getty.enable` instead of the other way around?

I'll test this locally tomorrow
