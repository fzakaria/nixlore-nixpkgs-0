From: "Gako358" <Gako358@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raiderio-client: init at 4.10.7
Date: Wed, 15 Apr 2026 16:41:16 +0000
Message-ID: <510344.c4253829076@nixpkgs.nixlore.dev>
In-Reply-To: <510344@nixpkgs.nixlore.dev>
References: <510344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510344#issuecomment-4253829076
X-GitHub-Login: Gako358
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-vet

buildFHSEnv constructs a fixed set of attributes to pass to runCommandLocal  and does not include strictDeps or __structuredAttrs. 

Even if I set them, they have zero effect on the final derivation.
