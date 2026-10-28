From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bintools-wrapper: speed up the rpath search and resolve library directories as the kernel does
Date: Wed, 28 Oct 2026 19:41:35 +0000
Message-ID: <579802.c6478836325@nixpkgs.nixlore.dev>
In-Reply-To: <579802@nixpkgs.nixlore.dev>
References: <579802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579802#issuecomment-6478836325
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron Good catch, and thanks for the careful review! Fixed the relative path problem (both for cwd inside the store, and for a symlink into the store from a cwd outside), and added tests.
