From: "BugsAplenty" <BugsAplenty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Thu, 26 Nov 2026 03:11:39 +0000
Message-ID: <570031.rc4703470199@nixpkgs.nixlore.dev>
In-Reply-To: <570031.rc4657522086@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.rc4657522086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4703470199
X-GitHub-Login: BugsAplenty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserial/package.nix b/pkgs/by-name/li/libserial/package.nix

Thanks, I took your suggestion and sent it upstream: https://github.com/crayzeewulf/libserial/pull/204

It fixes the libserial.pc paths for absolute install dirs and installs the Doxygen HTML. I'll keep the workarounds here until it's merged and I can pin a commit that has it, then drop them.
