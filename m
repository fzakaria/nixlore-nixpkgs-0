From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.wrapQtAppsHook: libqwayland.so uses incompatible Qt library. (6.10.0) [release]
Date: Tue, 03 Mar 2026 10:38:26 +0000
Message-ID: <496168.c3990136505@nixpkgs.nixlore.dev>
In-Reply-To: <496168@nixpkgs.nixlore.dev>
References: <496168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496168#issuecomment-3990136505
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the application uses its own vendored Qt version, you should not use wrapQtAppsHook.
