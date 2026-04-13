From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/network-interfaces: remove network-setup"
Date: Mon, 13 Apr 2026 13:21:56 +0000
Message-ID: <509378.c4236692871@nixpkgs.nixlore.dev>
In-Reply-To: <509378@nixpkgs.nixlore.dev>
References: <509378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509378#issuecomment-4236692871
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Well there's a difference between "reloaded" and "reactivated". "Reload" in systemd terminology just means to ask something politely to update itself and doesn't have to do with units being pulled in / started.
