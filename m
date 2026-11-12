From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syntax errors with a stricter Nix parser
Date: Thu, 12 Nov 2026 13:40:31 +0000
Message-ID: <586573.c6825199441@nixpkgs.nixlore.dev>
In-Reply-To: <586573@nixpkgs.nixlore.dev>
References: <586573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586573#issuecomment-6825199441
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does this mean

That means that `something + []` will fail anyway because `+` is not defined for lists, `.d` not defined for string and lambdas.
