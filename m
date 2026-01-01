From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awslambdaric: fix src hash
Date: Thu, 01 Jan 2026 21:46:29 +0000
Message-ID: <475420.r3622060973@nixpkgs.nixlore.dev>
In-Reply-To: <475420@nixpkgs.nixlore.dev>
References: <475420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475420#pullrequestreview-3622060973
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hah, in https://github.com/NixOS/nixpkgs/pull/429949 I forgot to update the `sha256`, so actually this all makes sense. It was still using `3.0.0` code apparently. Thanks!

Reviewed-by: austinbutler <austinbutler@users.noreply.github.com>
