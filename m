From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cuda: add cudaCapabilities argument
Date: Sun, 03 May 2026 00:09:52 +0000
Message-ID: <515928.c4365003875@nixpkgs.nixlore.dev>
In-Reply-To: <515928@nixpkgs.nixlore.dev>
References: <515928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515928#issuecomment-4365003875
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I was hoping to modify release-lib to support a matrix of (e.g.) `cudaCapabilities` sets.
- That would be a lot more convenient after moving `cuda*` config to the elaborated `system`/`hostPlatform`.
- Note that `nix-community` no longer hosts any `cuda` jobsets. Cf. nixos-cuda.org
- Also, kindly, confirm the PR description is human-written

Thanks!
