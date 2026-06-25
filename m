From: "in-a-dil-emma" <in-a-dil-emma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/system-path: don't link `/etc/xdg/` uncoditionally"
Date: Thu, 25 Jun 2026 12:51:48 +0000
Message-ID: <534752.c4799416948@nixpkgs.nixlore.dev>
In-Reply-To: <534752@nixpkgs.nixlore.dev>
References: <534752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534752#issuecomment-4799416948
X-GitHub-Login: in-a-dil-emma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I am not quite sure where to comment this.)
For KDE applications, the KConfig framework also reads config files from `/run/current-system/sw/etc/xdg` (among other places) as part of the KConfig overlay/layering feature. So it may be worth adding a comment to the original code, warning about vendored configs breaking if `/etc/xdg` is removed from `environment.pathsToLink`.
