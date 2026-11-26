From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage-webadmin: init at v0.2.3
Date: Thu, 26 Nov 2026 19:51:40 +0000
Message-ID: <593395.c7202036762@nixpkgs.nixlore.dev>
In-Reply-To: <593395@nixpkgs.nixlore.dev>
References: <593395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593395#issuecomment-7202036762
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now made `npmBuildScript` an argument which is only set within garage_2 to `build:integrated`.

That way the garage-webadmin package is a bit more useful on it's own.

Not 100% sure that's the right call though.
