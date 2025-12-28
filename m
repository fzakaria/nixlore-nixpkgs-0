From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Use pytest assertion rewriting
Date: Sun, 28 Dec 2025 11:00:09 +0000
Message-ID: <474613.c3694655262@nixpkgs.nixlore.dev>
In-Reply-To: <474613@nixpkgs.nixlore.dev>
References: <474613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474613#issuecomment-3694655262
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only gives the most basic information though, no?

I tried this a while ago and wasn't satisfied with the result (and having results comparable to the quality of pytest seemed to be far more complicated), so I went for a different route and nowadays, we have `t.assertEqual()` et al. in the test driver.
