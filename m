From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Thu, 28 Aug 2025 06:16:47 +0000
Message-ID: <431973.c3232052966@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3232052966
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC the setuptools<80.0 pin is because setuptools 80 deprecated the develop command, which is only used for development (https://github.com/pytorch/pytorch/issues/152276). Maybe we can just build with setuptools 80.9

edit: never mind, you are already doing it.
