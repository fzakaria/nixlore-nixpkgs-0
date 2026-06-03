From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.eval: init
Date: Wed, 03 Jun 2026 18:16:24 +0000
Message-ID: <477760.rc3350868288@nixpkgs.nixlore.dev>
In-Reply-To: <477760.rc3195069749@nixpkgs.nixlore.dev>
References: <477760@nixpkgs.nixlore.dev> <477760.rc3195069749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477760#discussion_r3350868288
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/eval/default.nix b/pkgs/test/eval/default.nix

I think we can actually use a ["dummy store"](https://nix.dev/manual/nix/latest/store/types/dummy-store) in this case, since we aren't expecting any store objects to be created.
