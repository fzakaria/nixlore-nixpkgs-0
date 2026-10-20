From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-actions-lock: init at 0.2.0
Date: Tue, 20 Oct 2026 15:18:06 +0000
Message-ID: <568617.c6294310404@nixpkgs.nixlore.dev>
In-Reply-To: <568617@nixpkgs.nixlore.dev>
References: <568617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568617#issuecomment-6294310404
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my maintained packages, I align `meta.platforms` with upstream support.
Since Hydra does not build packages for Windows, we can omit `broken = stdenv.hostPlatform.isWindows;`.
This is my understanding from the comment at https://github.com/NixOS/nixpkgs/pull/406363#discussion_r2094423783. Please let me know if I am mistaken.
