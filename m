From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] simplyplural-cli: init at 0.1.1
Date: Tue, 07 Apr 2026 20:05:04 +0000
Message-ID: <499520.rc3047578289@nixpkgs.nixlore.dev>
In-Reply-To: <499520.rc3046173844@nixpkgs.nixlore.dev>
References: <499520@nixpkgs.nixlore.dev> <499520.rc3046173844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499520#discussion_r3047578289
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplyplural-cli/package.nix b/pkgs/by-name/si/simplyplural-cli/package.nix

There is no strict convention you’re missing, so you’re right on that point. We mostly try to follow what already exists in nixpkgs for the sake of consistency.

I agree that attribute order is not especially important in itself, but keeping a familiar structure makes packages a bit easier to read and review. Over time, maintainers develop a kind of visual muscle memory, and that helps when editing/reviewing lots of files.
