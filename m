From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-oneapi-toolkit: use ocl-icd as the OpenCL loader
Date: Wed, 30 Sep 2026 17:59:00 +0000
Message-ID: <567831.rc4147712982@nixpkgs.nixlore.dev>
In-Reply-To: <567831.patch.93ccc9466daf@nixpkgs.nixlore.dev>
References: <567831@nixpkgs.nixlore.dev> <567831.patch.93ccc9466daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567831#discussion_r4147712982
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix

Is there any information about other differences between the vendored ocl-icd and the Nixpkgs one?

I'll merge this because it seems to be an improvement over status quo but we need to make sure we're not missing anything else.
