From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sun, 09 Nov 2025 01:08:49 +0000
Message-ID: <459868.rc2507396026@nixpkgs.nixlore.dev>
In-Reply-To: <459868@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2507396026
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencvsharp/package.nix b/pkgs/by-name/op/opencvsharp/package.nix

I do not think we should package OpenCV sharp as part of the wider nixpkgs ecosystem as last time i checked baballonia relies on a specific pinned version, it may be a better idea to build this specific version of opencv sharp as a passthrough in the baballonia package itself.
(apologies in advance if my terminology is incorrect i am referring to something similar to [what we do in VRCX](https://github.com/NixOS/nixpkgs/blob/52075708d7d07efb699263da5e09b82874d06c75/pkgs/by-name/vr/vrcx/package.nix#L92))
