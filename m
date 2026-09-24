From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] tor: 0.4.9.12 -> 0.4.9.13
Date: Thu, 24 Sep 2026 12:07:13 +0000
Message-ID: <566401.c5813759276@nixpkgs.nixlore.dev>
In-Reply-To: <566401@nixpkgs.nixlore.dev>
References: <566401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566401#issuecomment-5813759276
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `tor` tests fail in the darwin sandbox, this is known. not sure why, haven't had a darwin machine to investigate (we may just need to specify `__darwinAllowLocalNetworking = true;`). hydra and most users build with the sandbox off for darwin, so this is fine.

edit: #566527
