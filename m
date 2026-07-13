From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_test: Remove hostCpuOnly flag
Date: Mon, 13 Jul 2026 18:08:50 +0000
Message-ID: <541354.r4687455919@nixpkgs.nixlore.dev>
In-Reply-To: <541354@nixpkgs.nixlore.dev>
References: <541354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541354#pullrequestreview-4687455919
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but someone more familiar with Hydra should comment on your ordering question.

> The rest of the config assumes that the builders have binfmt OR the foreign VM stuff is already cached (which should be true in the nixpkgs build infra most of the time) plz advise if this is sensible.

Reviewed-by: jfly <jfly@users.noreply.github.com>
