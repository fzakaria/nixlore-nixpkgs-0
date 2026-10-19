From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Mon, 19 Oct 2026 14:17:24 +0000
Message-ID: <573955.c6269395430@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6269395430
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Finally, I hit some permissions issues getting the vocab source into the final build, which I got around initially by `chmod`'ing stuff, but was able to do it more cleanly by compiling the vocab in with factor directly, see `mkFactorUnwrappedWithExtraVocabs`

I just understood your issue! Okay, please read how to use `mkFactorApplication` instead of trying to fiddle your vocab into the tree by hand. There is ready-made tooling for distributing Factor applications with Nixpkgs (similar to buildPythonApplication etc.).
