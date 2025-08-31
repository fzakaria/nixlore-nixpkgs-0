From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mastodon: mastodon-tootctl broken when using sudo-rs
Date: Sun, 31 Aug 2025 20:45:11 +0000
Message-ID: <435839.c3240400013@nixpkgs.nixlore.dev>
In-Reply-To: <435839@nixpkgs.nixlore.dev>
References: <435839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435839#issuecomment-3240400013
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mastodon-tootctl` wrapper is really useful.

Fixing this should be trivial, this is how it was done in the Nextcloud module: https://github.com/NixOS/nixpkgs/pull/321771
