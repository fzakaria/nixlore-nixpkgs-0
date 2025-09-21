From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsertrix-crawler: init at 1.12.4
Date: Sun, 21 Sep 2025 12:32:49 +0000
Message-ID: <441904.c3315966977@nixpkgs.nixlore.dev>
In-Reply-To: <441904@nixpkgs.nixlore.dev>
References: <441904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441904#issuecomment-3315966977
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are both defaults — just like the container version you can override them. The resolution only concerns the capture of the browser in the virtual desktop.

I’m not sure how one could separate a crawler from a browser: browsertrix works better than wget because it can do things like scroll pages and run JavaScript to determine what other URLs need to be visited. With Nix this is nice because you can swap out any chromium browser with an override.
