From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-lumo: init at 0.5.11
Date: Thu, 10 Dec 2026 22:55:23 +0000
Message-ID: <589916.c7603297805@nixpkgs.nixlore.dev>
In-Reply-To: <589916@nixpkgs.nixlore.dev>
References: <589916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589916#issuecomment-7603297805
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing! The failure comes from building this expression against 26.05's cargo-tauri 2.11.0 which has a bug. I think the simplest fix for you would be to update to 26.11. 26.05 will be EOL soon (2026-12-31).
