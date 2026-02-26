From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Thu, 26 Feb 2026 01:27:27 +0000
Message-ID: <466611.rc2856376794@nixpkgs.nixlore.dev>
In-Reply-To: <466611.rc2854494371@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev> <466611.rc2854494371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#discussion_r2856376794
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix

i see. so the process to update the package as a whole is: bump `version` attribute & update `src.hash`, then manually update the refs here by fetching tip on `processing-examples` + `processing-website` repos, then invoke the `mitmCache`'s updateScript.
