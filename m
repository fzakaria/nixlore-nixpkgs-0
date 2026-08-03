From: "Blui42" <Blui42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix: use mkDefault for default values
Date: Mon, 03 Aug 2026 16:48:37 +0000
Message-ID: <548858.r4846524752@nixpkgs.nixlore.dev>
In-Reply-To: <548858@nixpkgs.nixlore.dev>
References: <548858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548858#pullrequestreview-4846524752
X-GitHub-Login: Blui42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is not the correct way to solve the issue. The `default` of `mkOption` doesn't need `mkDefault`.
