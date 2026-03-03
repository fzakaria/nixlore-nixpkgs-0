From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.wrapQtAppsHook: libqwayland.so uses incompatible Qt library. (6.10.0) [release]
Date: Tue, 03 Mar 2026 11:14:16 +0000
Message-ID: <496168.c3990322730@nixpkgs.nixlore.dev>
In-Reply-To: <496168@nixpkgs.nixlore.dev>
References: <496168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496168#issuecomment-3990322730
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, use the vendored xcb plugin and xwayland. There is no guarantees of ABI compatibility across Qt builds, even on the same source code version.
