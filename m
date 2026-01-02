From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add security.run0 module
Date: Fri, 02 Jan 2026 10:40:02 +0000
Message-ID: <468166.r3622903355@nixpkgs.nixlore.dev>
In-Reply-To: <468166@nixpkgs.nixlore.dev>
References: <468166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468166#pullrequestreview-3622903355
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM; but might be worth adding a comment to the option description that  `run0` only picks up things in the `PATH` of the target user; not the caller.  so e.g. binaries set in `users.users.arian.packages` will not be visible to it.

Which is quite different from sudo.

Reviewed-by: arianvp <arianvp@users.noreply.github.com>
