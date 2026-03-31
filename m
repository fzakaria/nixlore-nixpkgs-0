From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.kinfocenter: Network Interfaces page fails to load because aha is missing
Date: Tue, 31 Mar 2026 11:57:38 +0000
Message-ID: <505269.c4162106547@nixpkgs.nixlore.dev>
In-Reply-To: <505269@nixpkgs.nixlore.dev>
References: <505269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505269#issuecomment-4162106547
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so https://github.com/NixOS/nixpkgs/blob/master/pkgs/kde/plasma/kinfocenter/0001-tool-paths.patch needs an update 😅

The problem seems to be, that `aha` isn't replaced as all the other binaries are, but it still there as plain `aha` instead of `@aha@`:
https://github.com/NixOS/nixpkgs/blob/062ab017f37a911c871aee48113e2d77139b0504/pkgs/kde/plasma/kinfocenter/0001-tool-paths.patch#L260
