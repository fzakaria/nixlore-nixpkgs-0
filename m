From: "HarisDotParis" <HarisDotParis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron 37 EOL
Date: Mon, 26 Jan 2026 15:11:09 +0000
Message-ID: <483957.c3800086622@nixpkgs.nixlore.dev>
In-Reply-To: <483957@nixpkgs.nixlore.dev>
References: <483957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483957#issuecomment-3800086622
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We'll just mark electron_37(-bin) as insecure on stable, it won't be removed. However, we'll try to backport as many migrations away from electron_37 as possible, so that no packages become insecure from still depending on electron_37.

This means updates necessary for this purpose shall be backported to release as a security-related update, right?
