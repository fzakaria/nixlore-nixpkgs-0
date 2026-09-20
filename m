From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kata-runtime: make the package updateable by nixpkgs-update
Date: Sun, 20 Sep 2026 22:48:36 +0000
Message-ID: <565277.rc4058333648@nixpkgs.nixlore.dev>
In-Reply-To: <565277.rc4057653008@nixpkgs.nixlore.dev>
References: <565277@nixpkgs.nixlore.dev> <565277.rc4057653008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565277#discussion_r4058333648
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kata-runtime/update.sh b/pkgs/by-name/ka/kata-runtime/update.sh

Hey there, I'm new to optimizing derivations to work with nixpkgs-updater and wasn't aware of this mechanism. I got it to work without the update script, I had to make a slight change to make all of the kata image hashes to upgrade from the same host architecture.
