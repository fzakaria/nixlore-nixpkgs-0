From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: Fix cross builds with TCL, and Windows builds
Date: Wed, 09 Sep 2026 22:12:57 +0000
Message-ID: <553056.rc3973477443@nixpkgs.nixlore.dev>
In-Reply-To: <553056.patch.97ab3112c6a8@nixpkgs.nixlore.dev>
References: <553056@nixpkgs.nixlore.dev> <553056.patch.97ab3112c6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553056#discussion_r3973477443
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/separate-build-and-host-tcl.patch b/pkgs/development/libraries/sqlite/separate-build-and-host-tcl.patch

https://sqlite.org/forum/forumpost/757c61667c See the thread here. I am worried we got upstream feedback on the patch which got lost in "pending review" mode. But regardless, I think something like this patch is slated to make the next SQLite released based on that forum discussion.
