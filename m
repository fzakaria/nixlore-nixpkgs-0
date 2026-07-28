From: "pat42smith" <pat42smith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: trilium-desktop (nixos-26.05)
Date: Tue, 28 Jul 2026 20:54:11 +0000
Message-ID: <546491.c5109566142@nixpkgs.nixlore.dev>
In-Reply-To: <546491@nixpkgs.nixlore.dev>
References: <546491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546491#issuecomment-5109566142
X-GitHub-Login: pat42smith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Will Trilium be upgraded in 26.11?
2. In https://github.com/TriliumNext/Trilium/releases#release-v0.103.0, I see two changes labelled "breaking", both in the back-end scripting API:
a. api.cheerio deprecated, but not removed. This doesn't sound actually breaking, but maybe I am missing something.
b. api.axios removed. This is actually a security fix, so raises a question: which is more important, avoiding incompatible changes or fixing security problems?
3. Would it be possible to update the trilium package to a newer version, and have a trilium_0_102 package for those actually depending on api.axios?
