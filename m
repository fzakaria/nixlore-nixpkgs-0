From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appium-inspector: bump to electron_38
Date: Wed, 05 Nov 2025 08:23:29 +0000
Message-ID: <458571.c3489897624@nixpkgs.nixlore.dev>
In-Reply-To: <458571@nixpkgs.nixlore.dev>
References: <458571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458571#issuecomment-3489897624
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a quick note: this _will_ break silently at some point, and it's not the Electron maintainers responsibility to test each unpinned consumer of Electron on each bump of the `electron` attribute. So proceed at your own risk.
