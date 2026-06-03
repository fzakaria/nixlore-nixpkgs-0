From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.eval: init
Date: Wed, 03 Jun 2026 16:13:16 +0000
Message-ID: <477760.rc3350126900@nixpkgs.nixlore.dev>
In-Reply-To: <477760.patch.17cb143b8e44@nixpkgs.nixlore.dev>
References: <477760@nixpkgs.nixlore.dev> <477760.patch.17cb143b8e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477760#discussion_r3350126900
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/eval/default.nix b/pkgs/test/eval/default.nix

How about making the implementation logic a tester (e.g., `testers.testEvalSet`) and using it to construct `tests.eval`?

This way, we can construct another such test under `tests.trivial-builders` without reinventing the wheel.
