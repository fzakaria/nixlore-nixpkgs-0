From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gccgo: fails to build in 26.05
Date: Tue, 30 Jun 2026 19:50:30 +0000
Message-ID: <535606.c4847379873@nixpkgs.nixlore.dev>
In-Reply-To: <535606@nixpkgs.nixlore.dev>
References: <535606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535606#issuecomment-4847379873
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i believe this will be fixed by https://github.com/NixOS/nixpkgs/pull/532032. this was failing on unstable too, but that pr fixed it on staging-next: https://hydra.nixos.org/job/nixpkgs/staging-next/gccgo.x86_64-linux. haven't personally tested the fix on 26.05, though.
