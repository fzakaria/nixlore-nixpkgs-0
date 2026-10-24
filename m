From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tkinter-gl: build tkgl against correct tcl/tk version
Date: Sat, 24 Oct 2026 18:18:20 +0000
Message-ID: <577646.rc4368037835@nixpkgs.nixlore.dev>
In-Reply-To: <577646.patch.b59f70d5fbff@nixpkgs.nixlore.dev>
References: <577646@nixpkgs.nixlore.dev> <577646.patch.b59f70d5fbff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577646#discussion_r4368037835
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/square.py b/pkgs/development/python-modules/tkinter-gl/square.py

is there any logic that ensures this will exit once the window is succesfully created?
