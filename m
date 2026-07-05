From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Sun, 05 Jul 2026 08:49:54 +0000
Message-ID: <533995.rc3524581337@nixpkgs.nixlore.dev>
In-Reply-To: <533995.patch.f03d4697d2b6@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev> <533995.patch.f03d4697d2b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#discussion_r3524581337
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix

This description can be updated. It should mention that all settings that have a relevant environment variable can be used. 

The settings that have an `_FILE` env variable can also be used by adding a `File` suffix.

Additionally it could mention that the `LoadCredential` handles those `File` settings.

Lastly, for documentation sake we could mention that we don't use environment variables directly because of backwards compatibility.
