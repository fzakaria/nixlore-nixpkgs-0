From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.wrapQtAppsHook: add GTK3 GSettings schemas
Date: Mon, 14 Sep 2026 15:40:40 +0000
Message-ID: <563250.c5666589899@nixpkgs.nixlore.dev>
In-Reply-To: <563250@nixpkgs.nixlore.dev>
References: <563250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563250#issuecomment-5666589899
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I don't like this solution is that it leaks what is fundamentally a GTK concern into Qt implementations. I'd rather see something like https://github.com/NixOS/nixpkgs/pull/507455 or https://github.com/NixOS/nixpkgs/pull/271037 land. Also, whatever route is taken, there will need to be a treewide cleanup pass to get rid of all the wrapGAppsHook workaround nonsense that's been copy-pasted all over Qt apps whenever people hit this bug.
