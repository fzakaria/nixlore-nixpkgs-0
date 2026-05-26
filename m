From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: warn if wrappers are disabled and wrappers are defined
Date: Tue, 26 May 2026 14:36:12 +0000
Message-ID: <519464.c4545123891@nixpkgs.nixlore.dev>
In-Reply-To: <519464@nixpkgs.nixlore.dev>
References: <519464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519464#issuecomment-4545123891
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thinking about this further, maybe security.enableWrappers option should be deleted altogether, in favor of security.wrappers = lib.mkForce {}.

I added enableWrappers to enable a specific use case: disabling them and then re-enabling them altogether. Please read the commit messages of things you try to change: https://github.com/NixOS/nixpkgs/commit/7fad2c2e395784739c2ced5f9e3836583bb17f30

What you suggested used to be how it was and I changed it explicitly to enable a new feature. You're essentially undoing this work for no good reason 2 years after it has landed.
