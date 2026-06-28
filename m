From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage-webui: drop
Date: Sun, 28 Jun 2026 10:50:54 +0000
Message-ID: <534446.r4587417214@nixpkgs.nixlore.dev>
In-Reply-To: <534446@nixpkgs.nixlore.dev>
References: <534446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534446#pullrequestreview-4587417214
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There's also a maintained project here: https://git.deuxfleurs.fr/Deuxfleurs/garage-webadmin. I haven't done much research on how these projects are connected to each other, but the first difference I spot with the maintained one is it uses npm instead of pnpm.
If we want to package that, it should be a new package rather than a modification to this package, dropping this sounds reasonable.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
