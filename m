From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Thu, 22 Oct 2026 13:24:51 +0000
Message-ID: <577286.c6341876566@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#issuecomment-6341876566
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re pnpmDeps hash mismatch, seems to be what #565315 should fix (on macOS the `links` directory exists, on linux not)
