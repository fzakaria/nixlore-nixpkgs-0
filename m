From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Wed, 14 Oct 2026 04:53:34 +0000
Message-ID: <566223.c6161186956@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-6161186956
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes on top of `36f84629`:

- The release notes record that `pkgs.nvidia-modprobe` is gone and throws, pointing at `nvidiaPackages.<branch>.modprobe`.
- `verify.sh` fails with `exit 1` when the filters match no source URL. An empty run used to report success.
