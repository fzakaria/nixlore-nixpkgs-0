From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mautrix-{gmessages,meta,signal,slack,whatsapp}: remove olm in favor of goolm
Date: Wed, 17 Sep 2025 00:06:23 +0000
Message-ID: <443522.c3300724759@nixpkgs.nixlore.dev>
In-Reply-To: <443522@nixpkgs.nixlore.dev>
References: <443522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443522#issuecomment-3300724759
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a problematic issue.

On one side, there are known issues with `olm` library. For most use cases the aren't critical.
On the other side, `goolm` is "experimental" and hasn't undergone any security audits. Thus it could potentially house even worse vulnerabilities.

Best case scenario would be to migrate to `vodozemac`, but that requires changes in the mautrix packages source code. As I'm not a cryptography expert I don't know what's the lesser evil in this situation.
