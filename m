From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: make bundled pip prefer the system CA bundle
Date: Wed, 28 Oct 2026 16:49:52 +0000
Message-ID: <576524.r5686423298@nixpkgs.nixlore.dev>
In-Reply-To: <576524@nixpkgs.nixlore.dev>
References: <576524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576524#pullrequestreview-5686423298
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/certifi/env.patch to the vendored certifi instead. We don't want to maintain the same patch in multiple places.
