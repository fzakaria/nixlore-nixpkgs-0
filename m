From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immichframe: init at 1.0.29.0, nixos/immichframe: init module
Date: Sun, 07 Dec 2025 19:48:40 +0000
Message-ID: <463563.c3623098245@nixpkgs.nixlore.dev>
In-Reply-To: <463563@nixpkgs.nixlore.dev>
References: <463563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463563#issuecomment-3623098245
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is an API key mandatory? (Wondering if it should be xor or if no API key being specified is technically valid).

It is mandatory. I suppose it could technically be provided as an environment variable, but I don't know why anyone would do that given we have these 2 nice options. I think making it an xor will be a better experience for people using this module!
