From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scarab: build with .NET 10, modernize
Date: Sun, 29 Nov 2026 01:15:47 +0000
Message-ID: <594666.rc4729536424@nixpkgs.nixlore.dev>
In-Reply-To: <594666.patch.bb49c9e06e32@nixpkgs.nixlore.dev>
References: <594666@nixpkgs.nixlore.dev> <594666.patch.bb49c9e06e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594666#discussion_r4729536424
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scarab/scaling-settings.bash b/pkgs/by-name/sc/scarab/scaling-settings.bash
> @@ -1,7 +1,7 @@
>  # Keep existing value if it is already non-empty

Would be nice in general to see if we can get rid of this logic... or maybe push it upstream somehow. But that's for later.
