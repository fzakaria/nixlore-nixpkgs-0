From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasm-bindgen-cli_0_2_104: init at 0.2.104
Date: Thu, 09 Oct 2025 10:21:07 +0000
Message-ID: <443183.c3385185042@nixpkgs.nixlore.dev>
In-Reply-To: <443183@nixpkgs.nixlore.dev>
References: <443183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443183#issuecomment-3385185042
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Was I just completely ignored on this PR? I'm sure there's an argument to be made for packaging new versions before we have a use for them, but it would have been nice to actually have that discussion…

@alyssais 
I was under the impression that we don't need a new separate version either. I guess we can focus on removing the unnecessary versions. What do you think?
Should we approach it per package? We can migrate each package that is using wasm-bindgen to the latest version in separate PRs. If a version is not used anymore we can remove it.


> happy to work on a PR to unify all the versions! If you know a good design, feel free to be assign me a ticket for it. my goal is to have a faster/better way to keep up with wasm-bindgen-cli updates, since nixpkgs has lagged behind in recent months which can sometimes be inconvenient for rust/wasm projects

@insipx 
I'm happy to help with that. If you want to split the task let me know. I can look into the packages that are using wasm-bindgen and see if we can patch them to use the latest.
