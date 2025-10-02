From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Thu, 02 Oct 2025 19:33:16 +0000
Message-ID: <441728.c3362663193@nixpkgs.nixlore.dev>
In-Reply-To: <441728@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#issuecomment-3362663193
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the test script works; I will merge this as is.
Fixing the in-derivation-test will require fetching the model from hugging-face which will not be trivial. It can be worked on in a follow-up PR.

Can you please add a comment stating that @hoh ? Also, it would be great to mark the `.gpuCheck` attribute as broken.
