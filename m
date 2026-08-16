From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Sun, 16 Aug 2026 16:50:46 +0000
Message-ID: <551321.rc3792267958@nixpkgs.nixlore.dev>
In-Reply-To: <551321.patch.a940ebb9f51a@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.patch.a940ebb9f51a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3792267958
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/ocr.nix b/nixos/tests/nixos-test-driver/ocr.nix
> @@ -0,0 +1,86 @@
> +{

I think I've seen some other WIP PR using pytest for test-cases like this in the test driver. Wouldn't this be another case where we could do that?
