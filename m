From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/music-assistant: declared providers not installed due to missing dependencies
Date: Mon, 08 Sep 2025 14:41:59 +0000
Message-ID: <441144.c3266660082@nixpkgs.nixlore.dev>
In-Reply-To: <441144@nixpkgs.nixlore.dev>
References: <441144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441144#issuecomment-3266660082
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/music-assistant/server/commit/40d88f585b0b9ec23106cc14e5bb2fecc6bb014f

The AddStream/RemoveStream API endpoints have been removed due to https://github.com/advisories/GHSA-hgrc-r3ff-wxfq. See also https://github.com/badaix/snapcast/issues/1327.

https://web.archive.org/web/20250122151240/https://oxnan.com/posts/Snapcast_jsonrpc_rce
