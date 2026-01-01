From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: fix build by pinning nodejs 22
Date: Thu, 01 Jan 2026 11:24:16 +0000
Message-ID: <475848.c3703588698@nixpkgs.nixlore.dev>
In-Reply-To: <475848@nixpkgs.nixlore.dev>
References: <475848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475848#issuecomment-3703588698
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't fix building of latest 0.6.0 which produces similar error for different dependency.
https://nixpkgs-update-logs.nix-community.org/qwen-code/2025-12-29.log
This log is prior the fix but on my side error message is the same with the fix.

Should I seek the root of the problem upstream?
