From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: fix src.hash
Date: Wed, 03 Sep 2025 19:26:16 +0000
Message-ID: <439893.c3250497178@nixpkgs.nixlore.dev>
In-Reply-To: <439893@nixpkgs.nixlore.dev>
References: <439893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439893#issuecomment-3250497178
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They really should stop retagging, IIRC this has been far from the first time they did this...

In this particular case the tag was manually created before the release, which our update script used, and then the current tag was recreated by their release process. Changing our update script to only look for Github releases of Zed instead of nix-update's normal behavior of scanning for tags might be one solution.
