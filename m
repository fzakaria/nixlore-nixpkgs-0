From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: Use .attrs.json where possible
Date: Wed, 10 Jun 2026 06:27:44 +0000
Message-ID: <524404.c4667210020@nixpkgs.nixlore.dev>
In-Reply-To: <524404@nixpkgs.nixlore.dev>
References: <524404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524404#issuecomment-4667210020
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, what we should do right now is revert this, and then we can add tests for the edge cases, and then not reland this until the tests pass - or immediately land an assertion and a fix for every single thing in-tree that breaks under a hydra-sized eval, in one PR.
