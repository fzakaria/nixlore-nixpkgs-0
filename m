From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] removeBinaryBlobsHook: init
Date: Wed, 02 Dec 2026 15:39:53 +0000
Message-ID: <596565.c7350711250@nixpkgs.nixlore.dev>
In-Reply-To: <596565@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565#issuecomment-7350711250
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202153953.0x_kduuuN-VJ2w2Ud-SZq9pA3xbKkMe__k5zDyj71VA@z>

i think it'd be feasible to actually enable this by default *with the escape hatch and meta checking*. So far i only found breaks in [`gettext`](https://github.com/NixOS/nixpkgs/issues/596598), [`python3Packages.pyelftools`](https://github.com/eliben/pyelftools/tree/main/test) and [`python3Packages.testpath`](https://github.com/jupyter/testpath/tree/main/testpath) and i am most of the way done to building my server with this PR.
