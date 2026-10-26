From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages: don't copy cacert trust store, but symlink them
Date: Mon, 26 Oct 2026 10:57:32 +0000
Message-ID: <579170.c6414330082@nixpkgs.nixlore.dev>
In-Reply-To: <579170@nixpkgs.nixlore.dev>
References: <579170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579170#issuecomment-6414330082
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, of course Mix does a deep copy of the compiled dependencies, so this would need to get fixed in another hook. Not enough time for that…
