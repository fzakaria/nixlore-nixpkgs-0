From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Fri, 05 Sep 2025 01:07:56 +0000
Message-ID: <433247.rc2323845973@nixpkgs.nixlore.dev>
In-Reply-To: <433247.rc2314741201@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.rc2314741201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2323845973
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/cmake-fixes-7_9.patch b/pkgs/development/python-modules/cadquery-ocp/cmake-fixes-7_9.patch

Unfortunately the commits upstream have other changes related to the version bump to 7.9. Since we need to stay on 7.8 for now, I filtered for the changes in each commit related to the build files.
