From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angle: fix eval for exotic platforms
Date: Fri, 21 Aug 2026 08:09:34 +0000
Message-ID: <554834.c5367164511@nixpkgs.nixlore.dev>
In-Reply-To: <554834@nixpkgs.nixlore.dev>
References: <554834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554834#issuecomment-5367164511
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the original triplet on Darwin ends with Linux, so `--replace-fail` succeeds accidentally, and fixing the triplet breaks it. Switched to `--replace-warn` as `--replace-fail` is too strong here.
