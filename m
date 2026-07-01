From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-unittest: fix plugin.yaml for 1.1.0 platformCommand
Date: Wed, 01 Jul 2026 16:19:07 +0000
Message-ID: <527250.c4857575080@nixpkgs.nixlore.dev>
In-Reply-To: <527250@nixpkgs.nixlore.dev>
References: <527250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527250#issuecomment-4857575080
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again! I've gone ahead with #537022, so I'll close this one.

Just to clarify a bit: the patching strategy in #537022 feels a bit more flexible, and it cleans up the `installPhase` and `nativeCheckInputs` too.
