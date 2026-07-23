From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gnome2: drop package set
Date: Thu, 23 Jul 2026 21:54:43 +0000
Message-ID: <544888.c5063917207@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888#issuecomment-5063917207
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `jwm-settings-manager`: Safe to drop `gnome2.GConf`, in source code `src/common.cpp` it was used for managing GTK2 settings. In `data/jwm-placesmenu` it was used to get GTK icon config. They have GTK3 codepaths involving `gsettings`.
