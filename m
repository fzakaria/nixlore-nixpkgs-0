From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/splice.nix: remove special treatment for xorg
Date: Thu, 22 Jan 2026 13:58:10 +0000
Message-ID: <481666.c3784569622@nixpkgs.nixlore.dev>
In-Reply-To: <481666@nixpkgs.nixlore.dev>
References: <481666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481666#issuecomment-3784569622
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked into this PR, but maybe it's not ideal to have 3 copies of all xorg jobs?  Example:
https://hydra.nixos.org/eval/1822211?filter=libXScrnSaver
