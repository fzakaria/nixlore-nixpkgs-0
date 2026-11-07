From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/amazon-image: build with systemd-repart
Date: Sat, 07 Nov 2026 22:09:21 +0000
Message-ID: <582325.rc4503926917@nixpkgs.nixlore.dev>
In-Reply-To: <582325.rc4503906945@nixpkgs.nixlore.dev>
References: <582325@nixpkgs.nixlore.dev> <582325.rc4503906945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582325#discussion_r4503926917
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -217,6 +213,8 @@
> 
> +- In the x86_64 Amazon EC2 image, the root file system is now partition 3 instead of partition 2, and has no reserved blocks. `amazonImage.contents` entries only support `source` and `target`; `mode`, `user`, `group` and glob patterns no longer work.

these are breaking changes, especially the partition number changing.
