From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry_mac: fix the build with `sandbox = true`
Date: Sat, 16 Aug 2025 04:47:23 +0000
Message-ID: <431236.c3193384507@nixpkgs.nixlore.dev>
In-Reply-To: <431236@nixpkgs.nixlore.dev>
References: <431236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431236#issuecomment-3193384507
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We really need to write a `PlistBuddy(8)` that actually works. But thanks for catching that; fixed (hopefully?).
