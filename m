From: "l3u" <l3u@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgeotag: 1.8.0-unstable-2025-07-25 -> 1.8.0-unstable-2025-11-01 (fix crash on startup)
Date: Sat, 01 Nov 2025 12:12:12 +0000
Message-ID: <456815.c3476328671@nixpkgs.nixlore.dev>
In-Reply-To: <456815@nixpkgs.nixlore.dev>
References: <456815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456815#issuecomment-3476328671
X-GitHub-Login: l3u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file should be added as a resource file, not be installed. Apparently, the `qt_add_resources` call broke whilst removing the Qt5/KF5 support and during the source file handling reorganization I did recently. https://invent.kde.org/graphics/kgeotag/-/commit/879418eb57e96beb5be3e3a69d0bab2b666b7c7f should fix this. Please tell me if not!
