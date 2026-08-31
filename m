From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-calculator: Fix TLS support for currency conversion
Date: Mon, 31 Aug 2026 12:34:23 +0000
Message-ID: <476875.c5478437491@nixpkgs.nixlore.dev>
In-Reply-To: <476875@nixpkgs.nixlore.dev>
References: <476875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476875#issuecomment-5478437491
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This added glib-networking to gnome-calendar, not gnome-calculator, as pointed out in https://github.com/NixOS/nixpkgs/issues/558094. This probably wasn't intended. Real fix is in https://github.com/NixOS/nixpkgs/pull/558373.
