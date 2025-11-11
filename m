From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wild: make wrapped default, add wild-unwrapped
Date: Tue, 11 Nov 2025 21:45:35 +0000
Message-ID: <460568.c3518855217@nixpkgs.nixlore.dev>
In-Reply-To: <460568@nixpkgs.nixlore.dev>
References: <460568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460568#issuecomment-3518855217
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Happy to go with the flow here. is `mold` likewise updates?

I would attempt to do it, but I'm unsure about the consequences of suddently switching `mold` from unwrapped to wrapped.

Should it be done in steps? E.g. first rename `mold` to `mold-unwrapped`, let the release pass, and then `mold-wrapped` to `mold`? What are policies around this?
