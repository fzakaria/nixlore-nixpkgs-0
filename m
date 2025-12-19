From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corretto25: init at 25.0.1.9.1
Date: Fri, 19 Dec 2025 14:07:55 +0000
Message-ID: <472392.rc2635213887@nixpkgs.nixlore.dev>
In-Reply-To: <472392.patch.cdce1070e8f3@nixpkgs.nixlore.dev>
References: <472392@nixpkgs.nixlore.dev> <472392.patch.cdce1070e8f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472392#discussion_r2635213887
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/25.nix b/pkgs/development/compilers/corretto/25.nix

The patch is new and added by me (see below). I wonder why the patch is needed, though. I thought the `!atLeast23` from [here](https://github.com/rollf/nixpkgs/blob/master/pkgs/development/compilers/openjdk/generic.nix#L198) means that the patching is not necessary anymore starting with openJDK 23 and higher. Both [openJDK-25](https://github.com/openjdk/jdk25u/blob/master/make/common/TestFilesCompilation.gmk#L115) and [corretto-25](https://github.com/corretto/corretto-25/blob/develop/make/common/TestFilesCompilation.gmk#L115) have disabled `format` warnings in exactly the same way IMHO. But then, why is it _not_ needed to patch this for jdk25 but for corretto25?
