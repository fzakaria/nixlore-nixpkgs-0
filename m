From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.125.0 -> 0.128.0
Date: Fri, 01 May 2026 09:17:53 +0000
Message-ID: <515153.rc3172716458@nixpkgs.nixlore.dev>
In-Reply-To: <515153.rc3172382536@nixpkgs.nixlore.dev>
References: <515153@nixpkgs.nixlore.dev> <515153.rc3172382536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515153#discussion_r3172716458
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix

No I actually do prefer your approach, i.e. keeping the upstream LTO flags, I just didn't realise the fat-LTO was contributing to the binary size. Kind of obvious in hindsight though.
