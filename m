From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark failing packages as broken
Date: Sat, 01 Nov 2025 17:06:13 +0000
Message-ID: <451447.c3476562978@nixpkgs.nixlore.dev>
In-Reply-To: <451447@nixpkgs.nixlore.dev>
References: <451447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451447#issuecomment-3476562978
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some packages failed due to cmake v4 error. e.g. itk_5_2/getdp. itk is not broken, only mark broken for itk version 5.2.

Also, getdp's original source url is not available anymore, the fix will be getdp 4.0 (currently 4.0 is not released).
