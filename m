From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Tue, 12 Aug 2025 09:35:11 +0000
Message-ID: <428076.rc2269277771@nixpkgs.nixlore.dev>
In-Reply-To: <428076.patch.fa0cba1c398f@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.patch.fa0cba1c398f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2269277771
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix

CI adds the backport label for the changes in `ci/default.nix`. These changes are about the pinned nixpkgs. The pin is backported, so these changes should be, too. That's the only file, though - everything else from this PR does not need to be.

I'll keep the backport label and if it applies without conflicts, will edit the generated PR accordingly - otherwise do it manually.
