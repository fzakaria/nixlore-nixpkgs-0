From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-desktop: init at 25.04.9.2-2
Date: Mon, 09 Feb 2026 16:54:46 +0000
Message-ID: <485564.c3872849400@nixpkgs.nixlore.dev>
In-Reply-To: <485564@nixpkgs.nixlore.dev>
References: <485564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485564#issuecomment-3872849400
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed that collabora-online needs to be updated as well, and also https://github.com/NixOS/nixpkgs/pull/488018 CVE was fixed in 8.2.

So that means

- libreoffice-collabora: 25.04.1-1 -> 25.04.8-3
- collabora-online: 24.04.17-3 -> 25.04.8-3
- collabora-desktop:
  - coda-25.04.8.1-1 is the new release, so wait for new release?
  - or try to make `8.1-1` work with libreoffice-collabora 25.04.8-3?

To reduce the noise I will push once I feel the new version with libreoffice-collabora 8-3 is fully working.
