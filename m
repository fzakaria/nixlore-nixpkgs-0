From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elephant: init at 2.19.2, nixos/elephant: init service
Date: Mon, 26 Jan 2026 00:11:22 +0000
Message-ID: <483810.c3797440053@nixpkgs.nixlore.dev>
In-Reply-To: <483810@nixpkgs.nixlore.dev>
References: <483810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483810#issuecomment-3797440053
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a draft. I have manually tested that the `elephant` binary and its providers work as expected.

I've bundled the providers and the main binary together to ensure the Go build environment is identical for all providers and elephant itself.

I've defaulted most providers to `true`, but I'm not sure whether it would be better to make them all opt in instead.

Also, Elephant requires a background service to function, should I create the service at `nixos/modules/services/misc` in this pr, or should this be done externally in home-manager instead?
