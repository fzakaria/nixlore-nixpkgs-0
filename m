From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: move configure patching to tcl-8_6, make unconditional
Date: Tue, 15 Sep 2026 21:36:37 +0000
Message-ID: <563639.c5688431197@nixpkgs.nixlore.dev>
In-Reply-To: <563639@nixpkgs.nixlore.dev>
References: <563639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563639#issuecomment-5688431197
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making it unconditional makes it staging material. This may be a good call, but I am personally not sure about it.

This patch also leaves `tcl-9_0` cross broken. This should fix it too: https://github.com/NixOS/nixpkgs/pull/563717
