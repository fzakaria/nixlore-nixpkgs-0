From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okapi-ed: init at 0.4.1
Date: Wed, 15 Apr 2026 06:03:40 +0000
Message-ID: <505206.c4249662255@nixpkgs.nixlore.dev>
In-Reply-To: <505206@nixpkgs.nixlore.dev>
References: <505206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505206#issuecomment-4249662255
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah! So the nixpkgs CI failures with `nixpkgs-vet` regarding `__structuredAttrs` is very recent. Going forward, it seems that all new derivations that can build with `__structuredAttrs` enabled, will enforce enabling it.

This means that you should enable it. Which you've already done, thanks!
