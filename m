From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hare: modified hook: added support for tools; hare-update: init at 0.26.0.0
Date: Mon, 29 Jun 2026 20:56:32 +0000
Message-ID: <536666.rc3494658716@nixpkgs.nixlore.dev>
In-Reply-To: <536666.r4595314675@nixpkgs.nixlore.dev>
References: <536666@nixpkgs.nixlore.dev> <536666.r4595314675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536666#discussion_r3494658716
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haretoolshook/package.nix b/pkgs/by-name/ha/haretoolshook/package.nix

I am unsure of the value of this being a separate hook from `hareHook`. Is there a reason to not collect things to `HARE_TOOLPATH` in the normal `hareHook`?
