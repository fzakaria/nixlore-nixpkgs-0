From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hdf5: enable szip with libaec
Date: Tue, 26 May 2026 14:14:03 +0000
Message-ID: <509836.c4544908835@nixpkgs.nixlore.dev>
In-Reply-To: <509836@nixpkgs.nixlore.dev>
References: <509836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509836#issuecomment-4544908835
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report @hmenke. It seems that upstream hdf5 is not capable of using a static build of libaec and this is not directly Nixpkgs fault. I believe they will be willing to help you (or maybe you'd be able to use an LLM to fix that). Once you have a patch ready, that is also discussed (or even better - accepted) upstream, we might be able to merge into Nixpkgs' hdf5 build.
