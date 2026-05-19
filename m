From: "xmnlz" <xmnlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anytype: 0.54.11 -> 0.55.5
Date: Tue, 19 May 2026 12:10:03 +0000
Message-ID: <520906.c4487569134@nixpkgs.nixlore.dev>
In-Reply-To: <520906@nixpkgs.nixlore.dev>
References: <520906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520906#issuecomment-4487569134
X-GitHub-Login: xmnlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to make a buildable version https://github.com/xmnlz/nixpkgs/commit/47d09ce02ed4f82ffd18e6138ff2e68c3cfa6316.

* Build manually the keytar via `node-gyp`.
* Fixed `nativeMessagingHost` via  `GOCACHE`.
* Fixed permission errors on copy via `chmod -R u+w dist/` inside the `buildPhase` (im not sure if its a ok practice).
* Couldn't resolve  `npm prune --omit=dev`, it just infinitely hangs, but that might be my internet fault.

Hope that helps!
