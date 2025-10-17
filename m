From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-meta: 0.5.3 -> 25.12
Date: Fri, 17 Oct 2025 23:14:25 +0000
Message-ID: <452614.c3417489643@nixpkgs.nixlore.dev>
In-Reply-To: <452614@nixpkgs.nixlore.dev>
References: <452614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452614#issuecomment-3417489643
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient, the mautrix packages depend in olm, which is insecure.
That is the reason, why nixpkgs-review is broken.

I my opinion, goolm should be the default. That would fix problems like these.
