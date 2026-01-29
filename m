From: "vicgeentor" <vicgeentor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Thu, 29 Jan 2026 11:33:38 +0000
Message-ID: <482166.c3817089717@nixpkgs.nixlore.dev>
In-Reply-To: <482166@nixpkgs.nixlore.dev>
References: <482166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482166#issuecomment-3817089717
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can see it in the nixpkgs-review logs that are linked in my automated comments. I also commented a few lines of the build logs above. So when building this package sandboxed in the Github Action environment, it fails to build ffmpeg-full. But I find it weird that altough many packages are pulled from the nixos cache in the nixpks-review run, ffmpeg-full is not.
