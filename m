From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: set Electron window class
Date: Sun, 24 May 2026 08:14:26 +0000
Message-ID: <523537.c4527812560@nixpkgs.nixlore.dev>
In-Reply-To: <523537@nixpkgs.nixlore.dev>
References: <523537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523537#issuecomment-4527812560
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a regression in electron that caused this, version 41.5.2+ should fix it and make this workaround unnecessary. Could you please try if the issue still exists after updating to the latest nixos-unstable?
