From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feat(kde): introduce Plasma6 styling plugin `Klassy`
Date: Sun, 20 Jul 2025 13:31:28 +0000
Message-ID: <426928.r3036018342@nixpkgs.nixlore.dev>
In-Reply-To: <426928@nixpkgs.nixlore.dev>
References: <426928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426928#pullrequestreview-3036018342
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The file needs to be moved from `pkgs/kde/plasma`, as that directory is reserved for official Plasma packages. It should probably go into `pkgs/by-name`, since it doesn't use any of the shared KDE infrastructure anyway. Also, it is currently not actually possible to refer to the package you defined from anywhere, which also implies you have not actually tested this.
