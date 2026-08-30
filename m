From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-proxy: 0.10.0 -> 0.12.0
Date: Sun, 30 Aug 2026 10:54:57 +0000
Message-ID: <557944.c5468250833@nixpkgs.nixlore.dev>
In-Reply-To: <557944@nixpkgs.nixlore.dev>
References: <557944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557944#issuecomment-5468250833
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I accidentally listed `versionCheckHook` in both `nativeCheckInputs` and `nativeInstallCheckInputs`. Dropped it from `nativeCheckInputs`.
