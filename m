From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: add missing dependencies
Date: Thu, 12 Nov 2026 07:12:41 +0000
Message-ID: <586989.r5870558325@nixpkgs.nixlore.dev>
In-Reply-To: <586989@nixpkgs.nixlore.dev>
References: <586989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586989#pullrequestreview-5870558325
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

build failed on my btrfs machine same way as described above. i did successfully build this PR on a tmpfs though: `nix-build -A rcp --option build-dir /tmp`.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
