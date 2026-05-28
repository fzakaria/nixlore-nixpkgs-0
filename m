From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: set Electron window class
Date: Thu, 28 May 2026 22:31:01 +0000
Message-ID: <523537.c4568864417@nixpkgs.nixlore.dev>
In-Reply-To: <523537@nixpkgs.nixlore.dev>
References: <523537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523537#issuecomment-4568864417
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still present on unstable but the reason is because the wmclass is now `element`, not capital. Trying to set `--class` doesn't really make sense, we just need to keep the desktopitem in sync with the new value
