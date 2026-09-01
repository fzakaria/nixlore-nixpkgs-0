From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2025.1.5526-1 -> 2026.0.5677-1
Date: Tue, 01 Sep 2026 22:26:05 +0000
Message-ID: <558407.c5501260921@nixpkgs.nixlore.dev>
In-Reply-To: <558407@nixpkgs.nixlore.dev>
References: <558407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558407#issuecomment-5501260921
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol The other way to find missing libraries, particularly if you suspect there's a few, is to enter the FHS environment and use `ldd` on the executable and any libraries. I used to do that with the chroot based FHS but I've not found an easy way to do that with the Bubblewrap FHS Nixpkgs uses now.
