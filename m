From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo: no IFD
Date: Sat, 28 Mar 2026 20:48:28 +0000
Message-ID: <502944.c4148787950@nixpkgs.nixlore.dev>
In-Reply-To: <502944@nixpkgs.nixlore.dev>
References: <502944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502944#issuecomment-4148787950
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for implementing this. This has bugged me for a long time but I didn't really know how to use jq, so I never did so myself.

> This introduces caveats in terms of overwriting as it is now dependent on jq's merge behaviour.

Do you think that jq's merge behaviour could be different from Nix's `lib.recursiveUpdate`? I would find that surprising.
