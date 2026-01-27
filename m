From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equibop: make hash platform-specific
Date: Tue, 27 Jan 2026 16:54:22 +0000
Message-ID: <484421.c3806331679@nixpkgs.nixlore.dev>
In-Reply-To: <484421@nixpkgs.nixlore.dev>
References: <484421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484421#issuecomment-3806331679
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't the difference between meta.platforms and an explicit throw when we _cannot_ support a platform is that the former can be overriden with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM`? This feels like a package where we'd like to be explicit about the fail condition, because bypassing the warning would have zero benefits.

Sure. It doesn't hurt to keep it. I added it back.
