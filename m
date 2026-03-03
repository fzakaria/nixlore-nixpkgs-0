From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.wrapQtAppsHook: libqwayland.so uses incompatible Qt library. (6.10.0) [release]
Date: Tue, 03 Mar 2026 11:12:40 +0000
Message-ID: <496168.c3990314368@nixpkgs.nixlore.dev>
In-Reply-To: <496168@nixpkgs.nixlore.dev>
References: <496168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496168#issuecomment-3990314368
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 it seems like I have been aware of this but intentionally, but didn't document it. I used wrapQtApps because wayland was not vendored. Do you have any recommendations what to do? Just use vendored deps and inject the wayland.so with the correct version using an override?
