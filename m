From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: fix remote binary name
Date: Sun, 08 Feb 2026 22:38:22 +0000
Message-ID: <488384.c3868448106@nixpkgs.nixlore.dev>
In-Reply-To: <488384@nixpkgs.nixlore.dev>
References: <488384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488384#issuecomment-3868448106
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we should do at least one of these:
> 
>     * Directly extract the required name from Zed itself. The previous naming scheme worked in the past, so who knows how often they're going to change it. The relevant code path is here: https://github.com/zed-industries/zed/blob/f1f8c5523b93cde2a9c3813fcbb4532b0e2f7950/crates/remote/src/transport/ssh.rs#L639-L648
> 
>     * Write a NixOS test run Zed on one node and connect to a remote server on another node to catch another breaking change like this in the future.

Both would be relevant IMO.
