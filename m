From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: verible: aarch64-darwin hash mismatch
Date: Sat, 23 May 2026 23:57:48 +0000
Message-ID: <522679.c4526855575@nixpkgs.nixlore.dev>
In-Reply-To: <522679@nixpkgs.nixlore.dev>
References: <522679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522679#issuecomment-4526855575
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely caused by https://github.com/NixOS/nixpkgs/commit/5517af77e556d859829722bf8a0a25ed34d5e1cb which updated bazel, but didn't update the aarch64-darwin hash for verible.
