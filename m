From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: goverlay: fails to detect vkbasalt and vkcube on NixOS
Date: Sun, 15 Feb 2026 18:00:29 +0000
Message-ID: <490524.c3904919363@nixpkgs.nixlore.dev>
In-Reply-To: <490524@nixpkgs.nixlore.dev>
References: <490524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490524#issuecomment-3904919363
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was mentioned in an earlier PR here: https://github.com/NixOS/nixpkgs/pull/471269#issuecomment-3666948505

It's purely a cosmetic issue. You could in theory patch it, but I would imagine it would complicate the build if this were to change later.

Also, `vkcube` was removed from `vulkan-tools` for some time, hence using `pascube`.
