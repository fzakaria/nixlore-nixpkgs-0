From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Copy dmi_memory_id only if installed
Date: Fri, 09 Jan 2026 20:58:32 +0000
Message-ID: <475455.r3645554939@nixpkgs.nixlore.dev>
In-Reply-To: <475455@nixpkgs.nixlore.dev>
References: <475455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475455#pullrequestreview-3645554939
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

(second part of upstream's code that handles the conditional installation: https://github.com/systemd/systemd/blob/v259/src/udev/meson.build#L167-L171)

Untested (my POWER machine is busy testing other things rn), but makes sense to me.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
