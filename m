From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] galene-stt: init at 0.4; nixos/galene-stt: init
Date: Tue, 10 Nov 2026 15:11:54 +0000
Message-ID: <583596.rc4526610152@nixpkgs.nixlore.dev>
In-Reply-To: <583596.patch.2503e4efff96@nixpkgs.nixlore.dev>
References: <583596@nixpkgs.nixlore.dev> <583596.patch.2503e4efff96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583596#discussion_r4526610152
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
> @@ -1,92 +1,127 @@
> -{ runTest }:
> +{ runTest, pkgsLinux }:

Can you add a comment to explain why we need to use `pkgsLinux`?
