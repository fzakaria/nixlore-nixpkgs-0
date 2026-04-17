From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunar-client: move icon to spec-compliant location
Date: Fri, 17 Apr 2026 10:39:28 +0000
Message-ID: <495778.c4267303634@nixpkgs.nixlore.dev>
In-Reply-To: <495778@nixpkgs.nixlore.dev>
References: <495778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495778#issuecomment-4267303634
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems fine, so we can use `icons/` parent directory without any resolution specific subdirectory, right?
I went with pixmaps because I wanted to avoid having to make any fixes manually if eg. r-ryantm made an update in which the icon in appimage changed resolution and I would need to move it to a different resolution directory afterwards. So I assumed pixmaps would be the right place for icons with mixed resolutions.
