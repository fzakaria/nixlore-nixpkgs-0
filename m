From: "TheLimifiedLime" <TheLimifiedLime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.kde-material-you-colors: Improvements
Date: Thu, 29 Oct 2026 00:21:58 +0000
Message-ID: <580213.rc4407465348@nixpkgs.nixlore.dev>
In-Reply-To: <580213.r5691381832@nixpkgs.nixlore.dev>
References: <580213@nixpkgs.nixlore.dev> <580213.r5691381832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580213#discussion_r4407465348
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kde-material-you-colors/hide-warning.patch b/pkgs/by-name/kd/kde-material-you-colors/hide-warning.patch

As far as I can tell this is the only way to start the backend from the plasmoid itself? So without it there's no way to start it unless you start it by some other means. Not sure if we should include this, otherwise it looks good to me.
