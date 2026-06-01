From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-podman-exporter: init at 2.0.0
Date: Mon, 01 Jun 2026 19:47:24 +0000
Message-ID: <507097.c4595930274@nixpkgs.nixlore.dev>
In-Reply-To: <507097@nixpkgs.nixlore.dev>
References: <507097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507097#issuecomment-4595930274
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased and applied suggestions, minor note: `lib.mkIf` is not directly suitable for `after` because of a type mismatch.

edit: the NixOS test (`nixosTests.prometheus-exporters.podman`) also passes now after some more sandbox adjustments.
