From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 00:25:34 +0000
Message-ID: <477048.c3857118912@nixpkgs.nixlore.dev>
In-Reply-To: <477048@nixpkgs.nixlore.dev>
References: <477048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477048#issuecomment-3857118912
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotcha. The only thing I'm unsure about is closure size for users who aren't using systemd in their initrd but need cryptsetup, since the default leans toward systemd compat (which is fine in most of our usecases).
