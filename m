From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_fcast-receiver_2.2.1_=E2=86=92_3.0.4?=
Date: Sat, 28 Nov 2026 16:53:31 +0000
Message-ID: <594446.c7242592596@nixpkgs.nixlore.dev>
In-Reply-To: <594446@nixpkgs.nixlore.dev>
References: <594446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594446#issuecomment-7242592596
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the upstream version appears to be a complete rewrite of the original code requiring a full rewrite. The package.nix I pasted from AI does work. The one thing I'm a bit concerned about is the various different source clones which appear to be compensating for a lack of submodules in whatever it is cloning?

2.2.4 is not the correct version we need to target as this is from an old tree that is no longer being maintained
