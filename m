From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-c: 1.12.1 -> 1.12.2
Date: Wed, 11 Nov 2026 10:32:17 +0000
Message-ID: <584818.r5857349850@nixpkgs.nixlore.dev>
In-Reply-To: <584818@nixpkgs.nixlore.dev>
References: <584818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584818#pullrequestreview-5857349850
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Right, that's unrelated to this PR, the glibc bump likely broke it: https://hydra.nixos.org/build/352888885/step/1/log . I guess the fix should happen upstream, namespacing their custom pthread_once_t to prevent the clash.

It shouldn't block this one.

Reviewed-by: picnoir <picnoir@users.noreply.github.com>
