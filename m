From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] turnstone: init at 1.7.4, add nixos module
Date: Thu, 30 Jul 2026 03:48:14 +0000
Message-ID: <532604.rc3679807771@nixpkgs.nixlore.dev>
In-Reply-To: <532604.patch.95557be3095c@nixpkgs.nixlore.dev>
References: <532604@nixpkgs.nixlore.dev> <532604.patch.95557be3095c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532604#discussion_r3679807771
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/turnstone.nix b/nixos/tests/turnstone.nix
> @@ -0,0 +1,92 @@
> +import ./make-test-python.nix (

Please remember to register the test in `nixos/tests/all-tests.nix`
