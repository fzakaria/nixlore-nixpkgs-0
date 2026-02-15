From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balatro-mod-manager: init at 0.4.0
Date: Sun, 15 Feb 2026 03:27:55 +0000
Message-ID: <488158.c3903156671@nixpkgs.nixlore.dev>
In-Reply-To: <488158@nixpkgs.nixlore.dev>
References: <488158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488158#issuecomment-3903156671
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that test is flaky because of parallel checking, leave it enabled, and set the `dontUseCargoParallelTests` special attribute to `true`.
