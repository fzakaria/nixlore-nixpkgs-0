From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: move kernel configuration out of the platform structure
Date: Sat, 13 Jun 2026 19:08:31 +0000
Message-ID: <530133.c4699502317@nixpkgs.nixlore.dev>
In-Reply-To: <530133@nixpkgs.nixlore.dev>
References: <530133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530133#issuecomment-4699502317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else running into some problems when trying to migrate this:
`pkgs.stdenv.hostPlatform.linux-kernel.target` is now `pkgs.linux.target` I think.
