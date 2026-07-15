From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.paho-mqtt: regenerate certificates for tests
Date: Wed, 15 Jul 2026 07:59:08 +0000
Message-ID: <541855.c4978215206@nixpkgs.nixlore.dev>
In-Reply-To: <541855@nixpkgs.nixlore.dev>
References: <541855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541855#issuecomment-4978215206
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this PR seems to work well on 26.05, surprisingly it broke build of `python3Packages.paho-mqtt` on unstable/master, e.g. see  
https://hydra.nixos.org/build/337732239/nixlog/2/tail

_Retrying doesn't seem to help.  I also reproduce the issue locally._
