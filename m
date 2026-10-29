From: "Golbinex" <Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.kde-material-you-colors: Improvements
Date: Thu, 29 Oct 2026 18:54:43 +0000
Message-ID: <580213.rc4416600492@nixpkgs.nixlore.dev>
In-Reply-To: <580213.rc4407465348@nixpkgs.nixlore.dev>
References: <580213@nixpkgs.nixlore.dev> <580213.rc4407465348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580213#discussion_r4416600492
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kde-material-you-colors/hide-warning.patch b/pkgs/by-name/kd/kde-material-you-colors/hide-warning.patch

Forgot that the backend must be added to autostart with "Start && enable Autostart" button that is only available in the warning.

I fixed the warning and now it's correctly shown only when the backend is not running.
