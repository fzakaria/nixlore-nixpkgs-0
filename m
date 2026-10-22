From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk_6_0: fix experimental build with vulkan
Date: Thu, 22 Oct 2026 17:58:22 +0000
Message-ID: <577394.c6347602428@nixpkgs.nixlore.dev>
In-Reply-To: <577394@nixpkgs.nixlore.dev>
References: <577394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577394#issuecomment-6347602428
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there's already an open PR for this: https://github.com/NixOS/nixpkgs/pull/572178. Also, IIUC, vulkan-headers shouldn't need to be propagated "manually" by us and this is a bug in WebKit's CMake files instead: https://bugs.webkit.org/show_bug.cgi?id=327027.
