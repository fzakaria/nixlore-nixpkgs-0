From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: only set RUSTFLAGS if non-empty
Date: Tue, 25 Nov 2025 17:32:34 +0000
Message-ID: <464992.c3576763261@nixpkgs.nixlore.dev>
In-Reply-To: <464992@nixpkgs.nixlore.dev>
References: <464992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464992#issuecomment-3576763261
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good, but this doesn't change the fact that platform-specific RUSTFLAGS will lose effect once RUSTFLAGS is set 🫠 Only bringing us back to previous status

Right, but I am pretty sure that this is standard `cargo` behavior, so there's not much we can do about it
