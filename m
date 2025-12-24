From: "SrTobi" <SrTobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Wed, 24 Dec 2025 01:03:43 +0000
Message-ID: <468728.c3688321006@nixpkgs.nixlore.dev>
In-Reply-To: <468728@nixpkgs.nixlore.dev>
References: <468728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728#issuecomment-3688321006
X-GitHub-Login: SrTobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I had to add `libxkbcommon` to `--prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL libxkbcommon ]}` to make it work (otherwise I got a failure because a so could not be loaded)
