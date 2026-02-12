From: "lovistovis" <lovistovis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.mpv-sub-select: init at 0-unstable-2025-04-04
Date: Thu, 12 Feb 2026 15:42:18 +0000
Message-ID: <489622.c3891695411@nixpkgs.nixlore.dev>
In-Reply-To: <489622@nixpkgs.nixlore.dev>
References: <489622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489622#issuecomment-3891695411
X-GitHub-Login: lovistovis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding your note: If the package does not work without any config, a default config should be added. (Maybe in the postInstall step?) But I'm not sure, how home-manager would handle it then.

I moved the default search location to `$out/share/mpv/script-opts` and placed the default config there. The search location can still be changed like normal with home-manager if the end user wants to configure it themselves. Thanks for the feedback!
