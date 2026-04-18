From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libldac-dec: wireplumber crashes when receiving ldac audio over bluetooth
Date: Sat, 18 Apr 2026 01:44:18 +0000
Message-ID: <511056.c4272333555@nixpkgs.nixlore.dev>
In-Reply-To: <511056@nixpkgs.nixlore.dev>
References: <511056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511056#issuecomment-4272333555
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right `open-vela/external_libldac` can provide libldacBT-enc, libldacBT-dec, and libldacBT-abr. and we should only use that to avoid having conflicting symbols.
