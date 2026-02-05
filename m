From: "bnjmnt4n" <bnjmnt4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-pkgs: init at 0.11.0
Date: Thu, 05 Feb 2026 18:31:48 +0000
Message-ID: <478226.c3855446975@nixpkgs.nixlore.dev>
In-Reply-To: <478226@nixpkgs.nixlore.dev>
References: <478226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478226#issuecomment-3855446975
X-GitHub-Login: bnjmnt4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve found https://nixos.github.io/release-wiki/Release-Process.html, which explains the need for the `staging` branch to me. However, it’s not clear to me whether adding new packages to `staging` is fine if they depend on the changes which require large rebuilds (i.e. version bump of Go).
