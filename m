From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build with debug assertions disabled
Date: Fri, 02 Oct 2026 08:37:52 +0000
Message-ID: <569325.c5948329522@nixpkgs.nixlore.dev>
In-Reply-To: <569325@nixpkgs.nixlore.dev>
References: <569325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569325#issuecomment-5948329522
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we do what [meson recommends](https://mesonbuild.com/Quick-guide.html#using-meson-as-a-distro-packager), but at the time meson somewhat encourages `b_ndebug=if-release`
