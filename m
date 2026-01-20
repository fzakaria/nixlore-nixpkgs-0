From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Tue, 20 Jan 2026 12:16:31 +0000
Message-ID: <479132.r3681879393@nixpkgs.nixlore.dev>
In-Reply-To: <479132@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#pullrequestreview-3681879393
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I needed the gstreamer libs so audiosink works.
With this, the UI pops up and was usable AFAICT.

One could also argue that we could rename the binary from `OpenCode` to `opencode-desktop`.

Also, maybe a desktop item would be needed, see [`makeDesktopItem`](https://nixos.org/manual/nixpkgs/stable/#trivial-builder-makeDesktopItem).
