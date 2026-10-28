From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: use cacert bundle instead of vendored CA bundle
Date: Wed, 28 Oct 2026 16:48:16 +0000
Message-ID: <578553.r5686401720@nixpkgs.nixlore.dev>
In-Reply-To: <578553@nixpkgs.nixlore.dev>
References: <578553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578553#pullrequestreview-5686401720
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't we apply https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/certifi/env.patch to the vendored certifi instead?
