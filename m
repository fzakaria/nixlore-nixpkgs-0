From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry_mac: fix the build with `sandbox = true`
Date: Sun, 17 Aug 2025 00:33:57 +0000
Message-ID: <431236.c3194002732@nixpkgs.nixlore.dev>
In-Reply-To: <431236@nixpkgs.nixlore.dev>
References: <431236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431236#issuecomment-3194002732
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anything depends on it, it’ll be broken by the other cases we use `xcbuild` for this anyway. Anyone feel like spending an afternoon writing a more compatible `PlistBuddy(8)` and a test suite…?
