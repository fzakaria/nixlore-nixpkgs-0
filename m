From: "decromo" <decromo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: add libraries needed for Remote Play Together to Steam environment
Date: Wed, 04 Nov 2026 00:01:29 +0000
Message-ID: <582780.c6618659143@nixpkgs.nixlore.dev>
In-Reply-To: <582780@nixpkgs.nixlore.dev>
References: <582780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582780#issuecomment-6618659143
X-GitHub-Login: decromo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, both are present in steam's runtime, but this directory (.local/share/Steam/ubuntu12_32/steam-runtime) looks vestigial in the SteamRT3 client.
Before I said I tested both the beta and non-beta, however I got mixed up: both attempts were made on the SteamRT3 client (as it's a separate setting from the beta channel). After some testing on my other machine (same nixos/nixpkgs version as my main one), it looks like that remote play works flawlessly on the "legacy" client, but switching to the SteamRT3 made the same error pop up.
`/home/dec/.local/share/Steam/steamrt64/streaming_client: error while loading shared libraries: libXtst.so.6: cannot open shared object file: No such file or directory`
Is this an upstream issue?
