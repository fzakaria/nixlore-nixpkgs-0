From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ament-cmake-core-jazzy: init at 2.5.4-1
Date: Sun, 07 Sep 2025 01:46:07 +0000
Message-ID: <435794.r3194067222@nixpkgs.nixlore.dev>
In-Reply-To: <435794@nixpkgs.nixlore.dev>
References: <435794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435794#pullrequestreview-3194067222
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM. I would have put `ament-package ? python3Packages.ament-package` and `catkin-pkg ? python3Packages.catkin-pkg` in the function inputs but that's a personal preference that's not shared by everyone.

Reviewed-by: Pandapip1 <Pandapip1@users.noreply.github.com>
