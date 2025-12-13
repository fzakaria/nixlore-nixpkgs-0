From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Sat, 13 Dec 2025 17:37:28 +0000
Message-ID: <470251.r3574477840@nixpkgs.nixlore.dev>
In-Reply-To: <470251@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#pullrequestreview-3574477840
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I do appreciate your effort, but the whole system with urllib, threading, mixing 3-5 different ways to get the information about a plugin (including usage of undocumented, probably deprecated, XML API) is doomed to fail. This code is really not sustainable

Any efforts to improve this script will only drive the code more insane. We should really start looking at #380691.

(But that doesn't mean I block this, or any other, PR)
