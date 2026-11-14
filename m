From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: fix videos and GIFs not playing
Date: Sat, 14 Nov 2026 01:22:05 +0000
Message-ID: <587646.c6869274514@nixpkgs.nixlore.dev>
In-Reply-To: <587646@nixpkgs.nixlore.dev>
References: <587646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587646#issuecomment-6869274514
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After testing this in a clean VM (https://github.com/NixOS/nixpkgs/issues/507233#issuecomment-6869232878), I confirmed that both `--replace-fail` lines are necessary.
