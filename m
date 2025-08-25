From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: make RuntimeDirectory instanced
Date: Mon, 25 Aug 2025 21:50:46 +0000
Message-ID: <436857.c3221850027@nixpkgs.nixlore.dev>
In-Reply-To: <436857@nixpkgs.nixlore.dev>
References: <436857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436857#issuecomment-3221850027
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review!
I thought about it, but I feared that changing the naming convention from "anubis" or "anubis-<name>" would be a bit more confusing than I'd be comfortable with. Having `anubis-<name>/anubis-<name>.socket` path is very unwieldy... But at least it looks consistent with how it's been previously. But I don't have a hard opinion either way!
