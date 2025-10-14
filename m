From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtvirtualkeyboard: fix ELF non-determinism
Date: Tue, 14 Oct 2025 21:19:10 +0000
Message-ID: <452028.c3403654333@nixpkgs.nixlore.dev>
In-Reply-To: <452028@nixpkgs.nixlore.dev>
References: <452028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452028#issuecomment-3403654333
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. We need build-ids for debug info matching. If the build-ids are not deterministic, we need to figure out _why_.
