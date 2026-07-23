From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Cosmic stable 1.4.0
Date: Thu, 23 Jul 2026 02:53:53 +0000
Message-ID: <544750.c5053795118@nixpkgs.nixlore.dev>
In-Reply-To: <544750@nixpkgs.nixlore.dev>
References: <544750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544750#issuecomment-5053795118
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package `pop-gtk-theme` has been deprecated, but I didn;t remove it yet because `cosmic-settings-daemon` is still looking for it as a fallback in [src/battery.rs](https://github.com/pop-os/cosmic-settings-daemon/blob/e6ca13522a64227371bbd39bcfdffab3bb34d9b3/src/battery.rs#L192)
