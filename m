From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider requiring commit signing for committers
Date: Mon, 27 Apr 2026 01:31:40 +0000
Message-ID: <513832.c4323628473@nixpkgs.nixlore.dev>
In-Reply-To: <513832@nixpkgs.nixlore.dev>
References: <513832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513832#issuecomment-4323628473
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we support SSH key fingerprints (not just GPG) for maintainer-list.nix?

I don’t think so. But… we also don’t really use that `keys` field for anything, I think. I was anticipating that we’d probably just delegate the actual key management to GitHub here if we were to pursue this, at least at first.
