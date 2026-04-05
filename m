From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: fix aarch64-linux build failure
Date: Sun, 05 Apr 2026 14:59:48 +0000
Message-ID: <506893.r4059549848@nixpkgs.nixlore.dev>
In-Reply-To: <506893@nixpkgs.nixlore.dev>
References: <506893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506893#pullrequestreview-4059549848
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the patch is only relevant for a specific platform, then it must be conditionally included to avoid unnecessary rebuilds.
