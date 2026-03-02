From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scribus: Crashes immediately when launched through GNOME
Date: Mon, 02 Mar 2026 15:55:07 +0000
Message-ID: <487961.c3985239072@nixpkgs.nixlore.dev>
In-Reply-To: <487961@nixpkgs.nixlore.dev>
References: <487961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487961#issuecomment-3985239072
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@synalice https://github.com/NixOS/nixpkgs/pull/493436 should fix that. But it was not back-ported to `nixos-25.11` (which has the version `25.08.16`), so you may need to use `nixos-untable` for `shotcut`.
