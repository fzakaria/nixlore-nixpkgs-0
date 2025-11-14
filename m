From: "xenicle" <xenicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Winboat: Fails to launch since electron update
Date: Fri, 14 Nov 2025 15:36:50 +0000
Message-ID: <461457.c3533341489@nixpkgs.nixlore.dev>
In-Reply-To: <461457@nixpkgs.nixlore.dev>
References: <461457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461457#issuecomment-3533341489
X-GitHub-Login: xenicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks it worked !
I've adapted to my purpose :
`(unstable.winboat.override { electron = pkgs.electron_37; })`
