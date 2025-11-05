From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ispc: unbreak on darwin
Date: Wed, 05 Nov 2025 14:26:47 +0000
Message-ID: <458797.c3491516499@nixpkgs.nixlore.dev>
In-Reply-To: <458797@nixpkgs.nixlore.dev>
References: <458797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458797#issuecomment-3491516499
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures on `aarch64-darwin` are unrelated to this PR, while the `x86_64-darwin` error looks weird. Maybe we should mark `x86_64-darwin` again and wait for someone interested in investigating it, since I’m unable to fix it as I don’t have an `x86_64-darwin` device.
