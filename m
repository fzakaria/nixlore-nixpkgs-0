From: "sirn" <sirn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: patch trigger paths
Date: Sat, 25 Oct 2025 08:04:58 +0000
Message-ID: <453115.c3446161108@nixpkgs.nixlore.dev>
In-Reply-To: <453115@nixpkgs.nixlore.dev>
References: <453115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453115#issuecomment-3446161108
X-GitHub-Login: sirn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the PR to use `wrapProgram` instead.

As far as I can tell, the relevant cache files (mime.cache/index.theme/mimeinfo.cache) seems to update properly after applying the diff (tested by deleting these files from `/var/lib/flatpak/exports/share/*` and installing flatpak programs).
