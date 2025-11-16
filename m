From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privatebin: always update to latest release
Date: Sun, 16 Nov 2025 18:41:16 +0000
Message-ID: <462261.c3539119701@nixpkgs.nixlore.dev>
In-Reply-To: <462261@nixpkgs.nixlore.dev>
References: <462261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462261#issuecomment-3539119701
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was `nix-update-script` not working correctly or something?

see #462048. apparently `nix-update` uses the creation timestamp or something to determine the latest release. obviously we don't want to downgrade this package from `2.x` to `1.x`, so i think we should simply ask the github api for the latest release and use that.
