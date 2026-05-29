From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2025.0.5296 -> 2025.1.5524-1
Date: Fri, 29 May 2026 08:16:26 +0000
Message-ID: <525435.c4572489098@nixpkgs.nixlore.dev>
In-Reply-To: <525435@nixpkgs.nixlore.dev>
References: <525435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525435#issuecomment-4572489098
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the library dependencies of `dcvviewer` and its `.so` it seems they're now using GTK 4 instead of 3, added libepoxy, libwayland-client, libxcb, libxcb-dri3, libXi and
removed EGL, libva-x11. Doesn't look to be any differences between the Noble and Jammy versions so latest seems reasonable, ie., Noble.

Not sure when I'll be able to do more.
