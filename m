From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to `pkgs/by-name`
Date: Sat, 17 Jan 2026 19:42:58 +0000
Message-ID: <480855.rc2701406489@nixpkgs.nixlore.dev>
In-Reply-To: <480855.patch.23d433a5dcda@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev> <480855.patch.23d433a5dcda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855#discussion_r2701406489
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk3/hooks/clean-immodules-cache.sh b/pkgs/by-name/gt/gtk3/hooks/clean-immodules-cache.sh

Note for other reviewers: gtk hooks are being duplicated for each major version.
Since these files are rarely modified (the last 2 activities were 1 and 4 years ago), I'm pretty sure it's fine.
