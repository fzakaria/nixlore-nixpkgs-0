From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: add aarch64 lmstudio package
Date: Thu, 19 Feb 2026 22:26:44 +0000
Message-ID: <491906.c3930502359@nixpkgs.nixlore.dev>
In-Reply-To: <491906@nixpkgs.nixlore.dev>
References: <491906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491906#issuecomment-3930502359
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NikitosKey fwiw right now `lms` appears to be broken already, even for x64. The only program claimed by the package is `lm-studio`. I think we're going to be wanting to package up lms and the headless lm-studio daemon separately *anyways*, so I wouldn't sweat it as long as the GUI works; that's strictly better for aarch64 users than what we already have.

We're looking for better, not best.
