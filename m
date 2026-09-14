From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_11: 11.25.0 -> 11.27.0
Date: Mon, 14 Sep 2026 08:52:22 +0000
Message-ID: <562270.c5661438175@nixpkgs.nixlore.dev>
In-Reply-To: <562270@nixpkgs.nixlore.dev>
References: <562270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562270#issuecomment-5661438175
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `chiri` seems to override pnpm and apply some kind of patch. That fails with 11.26.0

Searching for `resoruceLimits` in pnpm 11.25.0 and 11.27.0, looks like they changed the naming convention for variables that affects us, I pushed a fix.
