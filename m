From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich
Date: Tue, 07 Oct 2025 20:20:22 +0000
Message-ID: <449630.c3378575222@nixpkgs.nixlore.dev>
In-Reply-To: <449630@nixpkgs.nixlore.dev>
References: <449630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449630#issuecomment-3378575222
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, I didn't notice the common CMake 4 issue. My bad. Also, #449273 should've fixed it, because I just rebuilt with commit 36f9b49cbf6da04b97b3485e9db482e31fcfdd34, and it works now.
