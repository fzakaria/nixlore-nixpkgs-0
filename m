From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-oneapi-toolkit: use ocl-icd as the OpenCL loader
Date: Mon, 28 Sep 2026 14:35:18 +0000
Message-ID: <567831.rc4123418348@nixpkgs.nixlore.dev>
In-Reply-To: <567831.patch.93ccc9466daf@nixpkgs.nixlore.dev>
References: <567831@nixpkgs.nixlore.dev> <567831.patch.93ccc9466daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567831#discussion_r4123418348
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix

Is there a reason to skip it if its a symlink? I assume the common case is symlinks from `../latest/..` to `../1.2.3/..`, but is that always the case?
