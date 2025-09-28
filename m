From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Sun, 28 Sep 2025 02:20:24 +0000
Message-ID: <446807.r3275241873@nixpkgs.nixlore.dev>
In-Reply-To: <446807@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#pullrequestreview-3275241873
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So with Python packages the proper thing to do is pull in `python3Packages` and use that for all accesses. Do not use `python3.pkgs`.
