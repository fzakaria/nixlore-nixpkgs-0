From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: xorg namespace cleanup
Date: Tue, 13 Jan 2026 01:21:04 +0000
Message-ID: <478832.c3741334518@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832#issuecomment-3741334518
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[At the risk of repeating myself](https://github.com/NixOS/nixpkgs/pull/478700#issuecomment-3732722551), PR descriptions should include an explanation for *why* the change is made, when it's not obvious. In this case it is highly non-obvious why you consider getting rid of the `xorg` namespace to be a "cleanup", so you'd better have a good explanation. At least what you said [here](https://github.com/NixOS/nixpkgs/pull/478700#issuecomment-3741268988) fails to convince me: there is no "right" to be a package set, it's just an arbitrary way of organising things; `xorg` seems like a sensible namespace for Xorg-related programs to me; even if you disagree, I don't think it is worth the effort to remove unless you have a **very good, concrete reason** to do so.

Closing for the same reason as last time. If you want to phase out the `xorg` namespace, **please open an issue first to discuss it with the community**, *then* if there is enough approval open a PR **referencing that issue**.
