From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: crash when exporting: Error std::bad_alloc sending event 3 to object file
Date: Mon, 26 Jan 2026 19:10:45 +0000
Message-ID: <483990.c3801275831@nixpkgs.nixlore.dev>
In-Reply-To: <483990@nixpkgs.nixlore.dev>
References: <483990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483990#issuecomment-3801275831
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohhh good catch, thanks a lot!! `~/.config/QtProject.conf` was weighting 513M, with a inside a filename like `/home/me/Téléééééééééééééééééééééééééééé…` that was continuing this way for several hundreds of Mb… No idea what created this mess, but removing it fixes the issue, thanks a lot! I guess we can close…
