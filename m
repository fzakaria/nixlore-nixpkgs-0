From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Wed, 25 Feb 2026 22:47:57 +0000
Message-ID: <466611.rc2855891082@nixpkgs.nixlore.dev>
In-Reply-To: <466611.rc2854425789@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev> <466611.rc2854425789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#discussion_r2855891082
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix

@Stefterv Did you intentionally patch the includeJavaMode step upstream instead of the includeJdk one? That seems to be the main difference between the two changes.
