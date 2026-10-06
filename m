From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.numpy: fix build
Date: Tue, 06 Oct 2026 12:03:19 +0000
Message-ID: <536047.c6015817885@nixpkgs.nixlore.dev>
In-Reply-To: <536047@nixpkgs.nixlore.dev>
References: <536047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536047#issuecomment-6015817885
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only user of `numpy_1` I can find is `linien`. Is it worth just dropping `numpy_1`?

I'm the maintainer and packager of `linien`, and personally I don't actively use it anymore, so I wouldn't mind too much if it'd be broken on the condition of `python3Packages.numpy.version >= 2`.
