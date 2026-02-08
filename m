From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 08:42:06 +0000
Message-ID: <487045.rc2778908517@nixpkgs.nixlore.dev>
In-Reply-To: <487045.rc2778854180@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.rc2778854180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2778908517
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/millennium-64.nix b/pkgs/by-name/mi/millennium/millennium-64.nix

OK, looked a bit at upstream build system, it's an absolute disaster (sorry). Literally 90% of what you're trying to work around here is just upstream holding cmake horribly wrong, and that is what needs to be fixed.
