From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: remove unnecessary kernel parameter
Date: Mon, 16 Mar 2026 11:01:31 +0000
Message-ID: <499412.c4066844728@nixpkgs.nixlore.dev>
In-Reply-To: <499412@nixpkgs.nixlore.dev>
References: <499412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499412#issuecomment-4066844728
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We do have 535 that's within this range, is it affected?

Oh I missed it. Yes, unsupported cards (eg all Geforce cards) would be affected, [here the docs for that version](https://download.nvidia.com/XFree86/Linux-x86_64/535.288.01/README/kernel_open.html). I'm pushing a version check, then.

I've never been very familiar with the numbering of nvidia drivers (is it proper semver?). I've selected the specific releases.
