From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.latest: 580.119.02 -> 590.48.01
Date: Sat, 20 Dec 2025 09:31:09 +0000
Message-ID: <472497.r3600920161@nixpkgs.nixlore.dev>
In-Reply-To: <472497@nixpkgs.nixlore.dev>
References: <472497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472497#pullrequestreview-3600920161
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on kwin6 / wayland / vkd3d.

Unlike major version bumps to the production driver, I'm inclined to backport this to 25.11, as it's opt-in and the name should give a pretty clear idea of what to expect when choosing `latest`.

On another note, this is the first (non-beta) release that does not support GPUs without the GSP, so GTX 9xx and 10xx are unsuppported now (and we'll have to keep the 580 series around for them when the production driver gets a major update).

Reviewed-by: niklaskorz <niklaskorz@users.noreply.github.com>
