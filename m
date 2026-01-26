From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: 0.15.8 -> 0.15.10
Date: Mon, 26 Jan 2026 18:07:27 +0000
Message-ID: <482647.c3800958296@nixpkgs.nixlore.dev>
In-Reply-To: <482647@nixpkgs.nixlore.dev>
References: <482647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482647#issuecomment-3800958296
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  That makes no sense to drop packages that are useful on nix-darwin, nix-darwin exists entirely for the purpose of making packages useful on darwin. Many packages don't work out-of-the-box on Linux either, that's why we have NixOS and modules that make those packages useful. If you want to orphan the package, please do so, I'll gladly adopt and maintain it instead.

I am concerned about the dependency implications here. On Linux, the packages and the module system coexist here

In this case, because nix-darwin is third-party repo, the package feels incomplete on its own

I don't mind it staying here (and maintaining it), I was just suggesting it be dropped due to reasons mentioned above
