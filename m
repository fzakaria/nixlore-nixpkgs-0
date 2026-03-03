From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commafeed: 6.2.0 -> 7.0.0
Date: Tue, 03 Mar 2026 01:41:47 +0000
Message-ID: <492912.c3988068835@nixpkgs.nixlore.dev>
In-Reply-To: <492912@nixpkgs.nixlore.dev>
References: <492912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492912#issuecomment-3988068835
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, then can you add `|| stdenv.hostPlatform.isAarch64` to the `meta.broken` attribute?
