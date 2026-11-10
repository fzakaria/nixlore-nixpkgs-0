From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: 2.7.2 -> 3.3.13
Date: Tue, 10 Nov 2026 11:16:51 +0000
Message-ID: <581890.c6765919135@nixpkgs.nixlore.dev>
In-Reply-To: <581890@nixpkgs.nixlore.dev>
References: <581890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581890#issuecomment-6765919135
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add some reasoning to my statement. As a package maintainer you're not just taking responsibility towards your own system but every consumer of that package is primarily relying on you to do handle updates and keep a look out for security aspects.

If that can't be ensured that is also totally fine and understandable. But we then should consider removing the package from nixpkgs. At least for the time being. If you still want to use it then you could just maintain the derivation externally.
