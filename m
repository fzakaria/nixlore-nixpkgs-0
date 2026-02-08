From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.221.5 -> 0.222.2
Date: Sun, 08 Feb 2026 09:49:27 +0000
Message-ID: <487011.c3866808094@nixpkgs.nixlore.dev>
In-Reply-To: <487011@nixpkgs.nixlore.dev>
References: <487011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487011#issuecomment-3866808094
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone else see this behavior? If so, the fix would be to simply append `+stable` on line 287. I can also make a separate bug/PR if necessary.

They seem to have changed the remote binary name to not only include the channel name but also commit hash and build id (if you try to use Zed from the official binaries; we omit these in the nixpkgs build). But yes, this is something to open a separate issue for.
