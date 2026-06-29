From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hare: modified hook: added support for tools; hare-update: init at 0.26.0.0
Date: Mon, 29 Jun 2026 21:01:16 +0000
Message-ID: <536666.rc3494682701@nixpkgs.nixlore.dev>
In-Reply-To: <536666.r4595314675@nixpkgs.nixlore.dev>
References: <536666@nixpkgs.nixlore.dev> <536666.r4595314675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536666#discussion_r3494682701
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/hare-tools.nix b/pkgs/top-level/hare-tools.nix

This probably shouldn't be a package set, and the tools should just be in the top-level scope. This scope doesn't really do anything, and scopes are not really for "organization".
