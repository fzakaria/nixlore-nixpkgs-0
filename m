From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eid-mw: Belgian eID Firefox extension can't find/configure the PKCS#11 module (manifests not on a searched path)
Date: Sun, 25 Oct 2026 18:37:51 +0000
Message-ID: <578743.c6401577271@nixpkgs.nixlore.dev>
In-Reply-To: <578743@nixpkgs.nixlore.dev>
References: <578743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578743#issuecomment-6401577271
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `firefox.override { ... }` that is in the package's description is the way to make firefox aware of the location of the necessary files.

Not sure what you consider the actual bug here. From what I gather you didn't follow the given instructions but still expected it to work?
