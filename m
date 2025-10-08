From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] webkitgtk_4_0: drop
Date: Wed, 08 Oct 2025 21:43:32 +0000
Message-ID: <450065.c3383338580@nixpkgs.nixlore.dev>
In-Reply-To: <450065@nixpkgs.nixlore.dev>
References: <450065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450065#issuecomment-3383338580
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cinny-desktop has been waiting on this. https://github.com/cinnyapp/cinny-desktop/pull/429
It currently depends on the insecure soup2-sys crate.

Bumping webkitgtk is not enough. It has to be updated to support Tauri v2
