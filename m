From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Sun, 30 Aug 2026 08:09:33 +0000
Message-ID: <557896.rc3888838085@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3888838085
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
> @@ -54,7 +67,7 @@ makeScopeWithSplicing' {
>      {
>        bootstrapStage = 0;

Should this be 1?
