From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redshift-plasma-applet: drop
Date: Fri, 07 Nov 2025 20:06:52 +0000
Message-ID: <455078.c3504681269@nixpkgs.nixlore.dev>
In-Reply-To: <455078@nixpkgs.nixlore.dev>
References: <455078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455078#issuecomment-3504681269
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am inclined to drop this.

The true upstream repository appears to be [here](https://invent.kde.org/plasma/plasma-redshift-control). It has a suitable CMakeLists. However, it has been archived and the last commit was in 2023.

Other mainstream upstream package managers do not seem to include it any more:
- https://repology.org/project/redshift-plasma-applet/versions
- https://repology.org/project/plasma-redshift-control/versions
E.g it was last included in Ubuntu 20.04.

KDE Plasma (v5.11 for Wayland and v5.17 for X11) introduced what this package does natively with the Night Color feature around 2019 [link](https://kde.org/announcements/plasma/5/5.17.0/).
