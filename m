From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix tray icon context menu of Qt 5 apps on KDE
Date: Fri, 20 Mar 2026 07:12:38 +0000
Message-ID: <501275.c4096170130@nixpkgs.nixlore.dev>
In-Reply-To: <501275@nixpkgs.nixlore.dev>
References: <501275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501275#issuecomment-4096170130
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this sucks, but I guess we have to. Can you put the package expression in by-name (and probably rename to libdbusmenu-qt5?), and probably explicitly flag as deprecated?
