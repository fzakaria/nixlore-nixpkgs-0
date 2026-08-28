From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Fri, 28 Aug 2026 07:32:19 +0000
Message-ID: <544033.rc3878753855@nixpkgs.nixlore.dev>
In-Reply-To: <544033.rc3878263131@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev> <544033.rc3878263131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#discussion_r3878753855
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/cantor/default.nix b/pkgs/kde/gear/cantor/default.nix

Yes, sorry, you're right. The idea was to do a full complete build cached by Hydra that doesn't force a full recompilation just to toggle a backend, while still allowing custom environments from a nix-shell. But since these are included in the closure anyway, there's no point in not including them in the PATH by default.
