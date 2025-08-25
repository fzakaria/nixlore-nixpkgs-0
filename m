From: "rfaulhaber" <rfaulhaber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Niri won't launch from login manager
Date: Mon, 25 Aug 2025 22:31:29 +0000
Message-ID: <430230.c3221939680@nixpkgs.nixlore.dev>
In-Reply-To: <430230@nixpkgs.nixlore.dev>
References: <430230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430230#issuecomment-3221939680
X-GitHub-Login: rfaulhaber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made an interesting discovery today. I upgraded my flake inputs but pinned mesa to 25.1.6, from the last working version I had, and lo and behold Niri works again. It seems to have broken when 25.2.0 was introduced to the unstable branch. I wonder if it's related to #436438 and the linked mesa bug? The nixpkgs commit I have pinned for mesa is `c87b95e25065c028d31a94f06a62927d18763fdf`.
