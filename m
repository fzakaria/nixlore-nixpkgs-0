From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marvisclient-linux: init at 1.0.1
Date: Wed, 07 Oct 2026 20:15:23 +0000
Message-ID: <565567.c6046021416@nixpkgs.nixlore.dev>
In-Reply-To: <565567@nixpkgs.nixlore.dev>
References: <565567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565567#issuecomment-6046021416
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apparently this package is compressed using `upx`. if you decompress it with `upx -d usr/bin/marvisclient-linux` in installPhase, it becomes dynamically linkend? but it cannot launch because it runs into `Could not create default EGL display: EGL_BAD_PARAMETER. Aborting...`
