From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Sat, 04 Jul 2026 13:20:43 +0000
Message-ID: <515744.c4882142219@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#issuecomment-4882142219
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @06kellyjac — just wanted to circle back on your review from May. I think I hit everything you flagged:

- Switched to `buildPythonApplication`
- Moved the big inline substitutions into a patch file
- Made the manager opt-in behind `withManager ? false`

If you get a minute to take another look, I&apos;d appreciate it.
