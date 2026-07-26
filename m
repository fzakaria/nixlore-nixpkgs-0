From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-container-registry: 4.39.0 -> 4.40.2
Date: Sun, 26 Jul 2026 10:55:51 +0000
Message-ID: <544520.c5083167529@nixpkgs.nixlore.dev>
In-Reply-To: <544520@nixpkgs.nixlore.dev>
References: <544520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544520#issuecomment-5083167529
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By my testing, this broke `nixosTests.gitlab.gitlab` but only on aarch64-linux, not on x86_64-linux.  No idea why really.  Retrying doesn't help.  Hydra: https://hydra.nixos.org/build/339270593
