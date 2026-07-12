From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: extract shared builder, init at 1.92.144
Date: Sun, 12 Jul 2026 21:41:54 +0000
Message-ID: <540488.c4952881887@nixpkgs.nixlore.dev>
In-Reply-To: <540488@nixpkgs.nixlore.dev>
References: <540488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540488#issuecomment-4952881887
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I missed one thing when I was reading it yesterday.
They try to keep `all-packages.nix` somewhat organized. The Brave entries should be in the `### APPLICATIONS` section which is in alphabetical-ish order, rather than the end of the file. (Currently it would go nearby line ~8482)

Other than that, I tested the browser build for x86_64-linux on nixos-unstable, tested the update script, and read through the new files for any obvious issues. Did not find any other issues.
