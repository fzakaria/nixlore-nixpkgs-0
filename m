From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: fix missing udev rules (#472729)
Date: Sun, 21 Dec 2025 11:01:59 +0000
Message-ID: <472818.c3678691486@nixpkgs.nixlore.dev>
In-Reply-To: <472818@nixpkgs.nixlore.dev>
References: <472818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472818#issuecomment-3678691486
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> udev rules were moved from `66-mirics.rules` into `install_lib.sh` in source.

How hard is that? I'm not sure if we have to maintain the udev rule file, which will get ignored pretty easily.
