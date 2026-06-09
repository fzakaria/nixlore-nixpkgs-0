From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura_core: set strictDeps, structuredAttrs, add versionCheckHook
Date: Tue, 09 Jun 2026 17:12:25 +0000
Message-ID: <520766.c4662159443@nixpkgs.nixlore.dev>
In-Reply-To: <520766@nixpkgs.nixlore.dev>
References: <520766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520766#issuecomment-4662159443
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, I don't know why but this PR broke zathura's link numbering (index numbers in `f`). 

Specifically the `__structuredAttrs = true;` which removes the `webp-pixbuf-loader` and `gdk-pixbuf-loaders.cache` dependency which seems to be required for link numbering.
