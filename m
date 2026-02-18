From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra: patch to build with .NET 8 (from EOL .NET 6)
Date: Wed, 18 Feb 2026 17:07:33 +0000
Message-ID: <490249.c3922028892@nixpkgs.nixlore.dev>
In-Reply-To: <490249@nixpkgs.nixlore.dev>
References: <490249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490249#issuecomment-3922028892
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which ones are you seeing? I'm not seeing anything runtime related, so I think it's okay.

For example these: https://github.com/NixOS/nixpkgs/blob/773dbb3e131acf51ce8c596744b7feac47322c17/pkgs/games/openra/engines/release/deps.json#L237-L251

If it doesn't actually use .NET 6 stuff in the end, then it's great. The `runtime.any.*` deps are on 4.3.0.
