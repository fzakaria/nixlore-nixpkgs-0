From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2026.07.04 -> 2026.08.19
Date: Thu, 20 Aug 2026 14:40:06 +0000
Message-ID: <554611.c5357430094@nixpkgs.nixlore.dev>
In-Reply-To: <554611@nixpkgs.nixlore.dev>
References: <554611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554611#issuecomment-5357430094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

staging-nixos is the wrong target branch, this would go to master. staging-nixos is for changes eg: in the kernel or nix which rebuilds all tests. There is also #554482 open which also updates curl-cffi, so going to take that one.
