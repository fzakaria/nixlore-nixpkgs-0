From: "oynqr" <oynqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart_0_15: fix build with system jemalloc
Date: Tue, 10 Nov 2026 12:47:47 +0000
Message-ID: <586026.c6767723814@nixpkgs.nixlore.dev>
In-Reply-To: <586026@nixpkgs.nixlore.dev>
References: <586026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586026#issuecomment-6767723814
X-GitHub-Login: oynqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered runtime segfaults and added a workaround for them. More packages are likely affected by this, a more general solution might be cleaner.
