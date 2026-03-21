From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.psycopg
Date: Sat, 21 Mar 2026 19:54:48 +0000
Message-ID: <502015.c4104183429@nixpkgs.nixlore.dev>
In-Reply-To: <502015@nixpkgs.nixlore.dev>
References: <502015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502015#issuecomment-4104183429
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also can confirm that an older commit from `nixos-25.11`, e.g. `fabb8c9deee281e50b1065002c9828f2cf7b2239` avoids the issue, I don't build `psycopg` at all in that case
