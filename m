From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zotero
Date: Thu, 15 Oct 2026 10:21:22 +0000
Message-ID: <568692.c6189832238@nixpkgs.nixlore.dev>
In-Reply-To: <568692@nixpkgs.nixlore.dev>
References: <568692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568692#issuecomment-6189832238
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maintainers chose the [PR using a prebuilt binary Firefox](https://github.com/NixOS/nixpkgs/pull/572466) over [this one](https://github.com/NixOS/nixpkgs/pull/569006). Soon™️ zotero will be unbroken on unstable.
You have to allow Firefox as insecure and unfree package, more precisely the string `firefox-esr-140-bin-unwrapped`.
