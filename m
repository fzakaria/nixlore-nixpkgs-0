From: "Tom94" <Tom94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tev: 1.29 -> 2.5.2
Date: Thu, 28 Aug 2025 10:43:12 +0000
Message-ID: <428032.c3232966076@nixpkgs.nixlore.dev>
In-Reply-To: <428032@nixpkgs.nixlore.dev>
References: <428032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428032#issuecomment-3232966076
X-GitHub-Login: Tom94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR to keep up with the latest release of **tev**. A nice side effect being that **tev** no longer depends on `zenity` at runtime, so I was able to simplify `package.nix` a bit. (wrapGAppsHook3 no longer needed)
