From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: retain gcroots while qemu is running
Date: Tue, 06 Oct 2026 16:23:14 +0000
Message-ID: <440579.c6020647048@nixpkgs.nixlore.dev>
In-Reply-To: <440579@nixpkgs.nixlore.dev>
References: <440579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440579#issuecomment-6020647048
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's the trick. It currently does on Linux and on Darwin with Lix. (I also posted a backport from Lix to nixcpp for Darwin but it's not merged yet.)
