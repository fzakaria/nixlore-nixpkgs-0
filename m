From: "ErrorNoInternet" <ErrorNoInternet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set cap_sys_nice capability
Date: Tue, 07 Apr 2026 09:42:01 +0000
Message-ID: <507419.c4198056204@nixpkgs.nixlore.dev>
In-Reply-To: <507419@nixpkgs.nixlore.dev>
References: <507419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507419#issuecomment-4198056204
X-GitHub-Login: ErrorNoInternet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can anyone confirm if screensharing is working? I've had someone tell me this breaks xdg-desktop-portal but it seems to be working for me.

Edit: can reproduce the screensharing issue in some cases. Related to not being able to access the `/proc/<pid>` files of a process with capabilities set.
