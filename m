From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix CMake 4.0 builds
Date: Fri, 17 Oct 2025 23:47:12 +0000
Message-ID: <451118.c3417525681@nixpkgs.nixlore.dev>
In-Reply-To: <451118@nixpkgs.nixlore.dev>
References: <451118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451118#issuecomment-3417525681
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to find out which version of cryptography fixed the issue and I narrowed it down to:

- 42.0.1 - present
- 42.0.4 - fixed

Unfortunately, bash decided to delete itself from my Nix store and now my system can't boot :)
