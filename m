From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Thu, 07 Aug 2025 15:27:28 +0000
Message-ID: <430636.rc2260678018@nixpkgs.nixlore.dev>
In-Reply-To: <430636.r3097672441@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev> <430636.r3097672441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#discussion_r2260678018
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calamares/global.patch b/pkgs/by-name/ca/calamares/global.patch
> @@ -0,0 +1,33 @@
> +diff --git a/src/libcalamares/GlobalStorage.h b/src/libcalamares/GlobalStorage.h

Have you checked whether upstream is open to a change like this?
