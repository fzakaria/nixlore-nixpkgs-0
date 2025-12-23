From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`"
Date: Tue, 23 Dec 2025 18:30:34 +0000
Message-ID: <473619.c3687568869@nixpkgs.nixlore.dev>
In-Reply-To: <473619@nixpkgs.nixlore.dev>
References: <473619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473619#issuecomment-3687568869
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several packages now need fetchTags explicitly enabled since this commit


https://github.com/NixOS/nixpkgs/pull/473003

https://github.com/NixOS/nixpkgs/pull/473002

https://github.com/NixOS/nixpkgs/pull/473067
