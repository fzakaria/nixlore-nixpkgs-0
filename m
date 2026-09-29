From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.mixReleaseSetupHook: restore postFixup behavior and maintain perms
Date: Tue, 29 Sep 2026 15:32:39 +0000
Message-ID: <568301.c5893408627@nixpkgs.nixlore.dev>
In-Reply-To: <568301@nixpkgs.nixlore.dev>
References: <568301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568301#issuecomment-5893408627
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually verified permissions of akkoma build, that executable bit was maintained.

Before:

𑁱 eza -lg result/lib/fast_html-2.5.0/priv/fasthtml_worker
.r--r--r-- 4.5M root root 31 Dec  1969 result/lib/fast_html-2.5.0/priv/fasthtml_worker

After:

𑁱 eza -lg result/lib/fast_html-2.5.0/priv/fasthtml_worker
.r-xr-xr-x 1.5M root root 31 Dec  1969 result/lib/fast_html-2.5.0/priv/fasthtml_worker
