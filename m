From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] bcachefs-tools: 1.31.7 -> 1.31.11
Date: Tue, 21 Oct 2025 16:08:37 +0000
Message-ID: <454223.c3427461146@nixpkgs.nixlore.dev>
In-Reply-To: <454223@nixpkgs.nixlore.dev>
References: <454223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454223#issuecomment-3427461146
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively set `versionCheckProgram` manually, merge it for now, and soon enough the `versionCheckHook` change will make its way to release-25.11 when we start on 26.05.
There will hopefully be a treewide to catch cases like these where `versionCheckProgram`'s last component matches `mainProgram`
