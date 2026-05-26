From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: warn if wrappers are disabled and wrappers are defined
Date: Tue, 26 May 2026 14:50:20 +0000
Message-ID: <519464.c4545251382@nixpkgs.nixlore.dev>
In-Reply-To: <519464@nixpkgs.nixlore.dev>
References: <519464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519464#issuecomment-4545251382
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added enableWrappers to enable a specific use case: disabling them and then re-enabling them altogether. Please read the commit messages of things you try to change: [7fad2c2](https://github.com/NixOS/nixpkgs/commit/7fad2c2e395784739c2ced5f9e3836583bb17f30)

I see, thanks for the context. I understand now why this won't work with `security.wrappers = lib.mkForce {}`. I still think though that this `lib.mkDefault` usecase is rare, but I won't mind too much either way.
