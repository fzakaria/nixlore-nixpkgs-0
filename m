From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: mark as insecure due to accepting eMudhra TLS certs
Date: Mon, 09 Nov 2026 02:55:22 +0000
Message-ID: <584791.c6731119661@nixpkgs.nixlore.dev>
In-Reply-To: <584791@nixpkgs.nixlore.dev>
References: <584791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584791#issuecomment-6731119661
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with Nixpkgs at [cde6a2f](https://github.com/NixOS/nixpkgs/commit/cde6a2f2d567317767c02db997df64519be269cb) I don't see any of those certificates being accepted.

@rnhmjoj On my machine, with the same commit Qutebrowser still suffers from https://github.com/NixOS/nixpkgs/issues/584788, I also tried cleaning `~/.pki` but still.
