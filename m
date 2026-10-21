From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Wed, 21 Oct 2026 10:51:17 +0000
Message-ID: <573955.c6314152206@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6314152206
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news! I was able to attack the caching problem for application deployment.

Introducing a `factor-packages.staging-images` package that enables `buildFactorApplication` to use staging images to speed up deployment.

@mrjbq7 Could you take a look at `staging.nix`? What I want to happen here is that Factor build all possible staging images that a user could want. How could that be done?
