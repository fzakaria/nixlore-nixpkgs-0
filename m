From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.systemd: init
Date: Thu, 08 Oct 2026 07:49:30 +0000
Message-ID: <569853.c6055302187@nixpkgs.nixlore.dev>
In-Reply-To: <569853@nixpkgs.nixlore.dev>
References: <569853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569853#issuecomment-6055302187
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, of course this induces rebuilds to systemd.
@RaitoBezarius unless there's any objections from you, I'd try to get rid of the rebuild (should be a matter of gating the meson flags behind optionals) and reverse this on staging.
