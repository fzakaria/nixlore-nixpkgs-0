From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: ProtectHome=yes prevents the config file from be installed in the home directory
Date: Tue, 28 Apr 2026 09:10:05 +0000
Message-ID: <514206.c4333859735@nixpkgs.nixlore.dev>
In-Reply-To: <514206@nixpkgs.nixlore.dev>
References: <514206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514206#issuecomment-4333859735
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or by raising a warning if home paths are defined, so that it does not catch people by surprise.

Would be nice assuming there's a nice way to do so, wouldnt want to add another thing this use case needs to overwrite.

My vote would be for a comment in the module on the relavent line, or the descriptions of the relavent path options
