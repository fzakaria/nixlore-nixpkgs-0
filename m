From: "BouleJaune" <BouleJaune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grafana-to-ntfy: 0-unstable-2025-01-25 -> 2026.4.29, fix module bugs, add NixOS test
Date: Wed, 22 Apr 2026 20:42:39 +0000
Message-ID: <503343.c4299814588@nixpkgs.nixlore.dev>
In-Reply-To: <503343@nixpkgs.nixlore.dev>
References: <503343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503343#issuecomment-4299814588
X-GitHub-Login: BouleJaune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Can someone review this ?
The current module (in stable or unstable) is unusable due to the bug in the mentioned PR if you do need ``ntfyBAuthPass`` to be set to ``null`` . Also this PR adds a lot of features to the module that are really needed
