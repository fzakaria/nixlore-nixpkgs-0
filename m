From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: don't set `COOKIE_SECURE=false` by default
Date: Mon, 09 Nov 2026 15:32:58 +0000
Message-ID: <582518.r5828212827@nixpkgs.nixlore.dev>
In-Reply-To: <582518@nixpkgs.nixlore.dev>
References: <582518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582518#pullrequestreview-5828212827
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fine with me. I don't think we need to worry about this being a potential breaking change as the upstream default is much better than what we had and a security improvement. Also, its failure mode is IMHO negligible.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
