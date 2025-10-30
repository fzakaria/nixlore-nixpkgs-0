From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.0.0 -> 1.0.3, add linux support
Date: Thu, 30 Oct 2025 12:24:19 +0000
Message-ID: <453579.c3467739659@nixpkgs.nixlore.dev>
In-Reply-To: <453579@nixpkgs.nixlore.dev>
References: <453579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453579#issuecomment-3467739659
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reworked the update script so that the Linux version is no longer following Flathub, and we don't need to read curl headers to get the macOS version; now it's just getting data from fastmailcdn.com directly.
