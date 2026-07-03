From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: assert user's membership in podman
Date: Fri, 03 Jul 2026 16:31:53 +0000
Message-ID: <536388.r4627113589@nixpkgs.nixlore.dev>
In-Reply-To: <536388@nixpkgs.nixlore.dev>
References: <536388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536388#pullrequestreview-4627113589
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This assertion triggers for `nixosTests.oci-containers.podman-rootless-healthy`.

Which brings me to my question: why is this needed in the first place? Which error were you facing?

Podman doesn't have a daemon like docker, but does all of this in your local session for rootless, so I'm not sure I understand why that's needed?
