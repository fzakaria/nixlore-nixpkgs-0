From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.7.0
Date: Tue, 01 Sep 2026 15:08:51 +0000
Message-ID: <556651.c5496063117@nixpkgs.nixlore.dev>
In-Reply-To: <556651@nixpkgs.nixlore.dev>
References: <556651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556651#issuecomment-5496063117
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing can we switch from the module from using ``power-profiles-daemon`` to upstream recommended default of ``system76-power``? The battery threshold feature depends on it and doesn't work with ``power-profiles-daemon``. In my opinion we should probably try to keep close to upstream defaults as much as possible.
