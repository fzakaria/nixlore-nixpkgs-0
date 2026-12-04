From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libppd links Sortix libz instead of zlib; in cups-filters it hijacks libz.so.1 for qpdf, some PDFs print blank
Date: Fri, 04 Dec 2026 01:48:35 +0000
Message-ID: <592605.c7398252431@nixpkgs.nixlore.dev>
In-Reply-To: <592605@nixpkgs.nixlore.dev>
References: <592605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592605#issuecomment-7398252431
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * About 30 packages in nixpkgs take `libz` rather than `zlib` as an input (e.g. bootc, martin, saunafs, spatialite-tools, inko, some python modules). Wherever one shares a process with zlib users, the same silent soname clash decides which implementation everybody gets. Worth checking whether those were meant to be `zlib`.

as of https://github.com/NixOS/nixpkgs/pull/597089, `libz` is now gone completely
