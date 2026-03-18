From: "VZstless" <VZstless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoolap: init at 0.3.7
Date: Wed, 18 Mar 2026 09:33:49 +0000
Message-ID: <500725.c4081059411@nixpkgs.nixlore.dev>
In-Reply-To: <500725@nixpkgs.nixlore.dev>
References: <500725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500725#issuecomment-4081059411
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this environment variable doesn't fix this issue I'll try to make a patch, I don't have any aarch64-darwin device by my hand.
It seems that in original `Cargo.toml` there is no specification for panic strategy in `dev` target, however this specification is existing in `release` target.
