From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] t3code: 0.1.0 -> 0.1.2
Date: Fri, 23 Oct 2026 16:42:16 +0000
Message-ID: <577858.c6369927705@nixpkgs.nixlore.dev>
In-Reply-To: <577858@nixpkgs.nixlore.dev>
References: <577858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577858#issuecomment-6369927705
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> got hash mismatch on pnpmDeps in darwin

thanks. switched to `fetcherVersion = 5` and regenerated the hash to address the virtual store reproducibility issue. the full x86_64-linux build passes. could you rerun the Darwin review?
