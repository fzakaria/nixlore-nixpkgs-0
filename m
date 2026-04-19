From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld64: 954.16 -> 956.6
Date: Sun, 19 Apr 2026 12:58:18 +0000
Message-ID: <510469.rc3106858548@nixpkgs.nixlore.dev>
In-Reply-To: <510469.patch.718273bab006@nixpkgs.nixlore.dev>
References: <510469@nixpkgs.nixlore.dev> <510469.patch.718273bab006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510469#discussion_r3106858548
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/patches/0021-Support-text-based-stubs-with-compatible-architectur.patch b/pkgs/by-name/ld/ld64/patches/0021-Support-text-based-stubs-with-compatible-architectur.patch
> @@ -0,0 +1,35 @@
> +From f18377dd297f669be5b9fbf10c132698f452c318 Mon Sep 17 00:00:00 2001
> +From: Randy Eckenrode <randy@largeandhighquality.com>
> +Date: Tue, 14 Apr 2026 21:35:22 -0400
> +Subject: [PATCH] Support text-based stubs with compatible architectures

Does this match what e.g. LLD does?
