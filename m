From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Tue, 14 Oct 2025 09:14:35 +0000
Message-ID: <445078.rc2428469538@nixpkgs.nixlore.dev>
In-Reply-To: <445078.patch.974b7b39d7c2@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev> <445078.patch.974b7b39d7c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#discussion_r2428469538
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinygltf/package.nix b/pkgs/by-name/ti/tinygltf/package.nix

This currently vendors `nlohmann_json` and `stb`, they probly can just be propegated instead of installing by setting the cmake flag  `TINYGLTF_INSTALL_VENDOR` to off and adding them to `propagatedBuildInputs`.
