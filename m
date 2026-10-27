From: "svenjacobs" <svenjacobs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: CLAUDE_CODE_CERT_STORE=system breaks TLS on darwin (UNABLE_TO_GET_ISSUER_CERT_LOCALLY)
Date: Tue, 27 Oct 2026 14:50:21 +0000
Message-ID: <579204.c6445146474@nixpkgs.nixlore.dev>
In-Reply-To: <579204@nixpkgs.nixlore.dev>
References: <579204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579204#issuecomment-6445146474
X-GitHub-Login: svenjacobs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same on my aarch64-darwin machine (MDM-managed Mac, Determinate Nix, standalone Home Manager) with claude-code 2.1.309, since an update that brought in #576509. Every API request fails with `UNABLE_TO_GET_ISSUER_CERT_LOCALLY`. `CLAUDE_CODE_CERT_STORE=bundled,system` fixes it. I set it in `home.sessionVariables` for now.
