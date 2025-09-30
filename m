From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level/release.nix: add jobs for packages rebuilt by enableRocm
Date: Tue, 30 Sep 2025 15:46:43 +0000
Message-ID: <446976.c3352817176@nixpkgs.nixlore.dev>
In-Reply-To: <446976@nixpkgs.nixlore.dev>
References: <446976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446976#issuecomment-3352817176
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to continue with the status-quo of adding `llama-cpp-rocm` and similar aliases on an adhoc basis I'm mostly fine with that, although it's hard for us to add correct aliases with overrides deep into the python package set so those won't get cached. At least we have one for `torch` that works.
