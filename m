From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy_2: fix for test failure on i686
Date: Thu, 23 Jul 2026 08:29:20 +0000
Message-ID: <544098.c5056137422@nixpkgs.nixlore.dev>
In-Reply-To: <544098@nixpkgs.nixlore.dev>
References: <544098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544098#issuecomment-5056137422
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed upstream and I updated the PR to import the patch with the fix.

FWIW this prevents `services.pipewire.alsa.support32Bit` from working, which is enabled by the steam module. Would be nice to get this into the next staging window.
