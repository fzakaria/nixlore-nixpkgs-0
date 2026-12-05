From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1.1.0 -> 1.1.1
Date: Sat, 05 Dec 2026 07:46:02 +0000
Message-ID: <597429.c7434379017@nixpkgs.nixlore.dev>
In-Reply-To: <597429@nixpkgs.nixlore.dev>
References: <597429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597429#issuecomment-7434379017
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@EvilBoi123 I can still build the same drv `/nix/store/2d5p8lmd5jddmym793j9vc7ddxmlhx9n-llama-cpp-1.1.1.drv` successfully on my machine. Since test-llama-mmap reads a temporary file with O_DIRECT, the failure maybe depends on the filesystem of your Nix build directory, so please check filesystems.
Also, Can you paste a full log from `nix log /nix/store/2d5p8lmd5jddmym793j9vc7ddxmlhx9n-llama-cpp-1.1.1.drv`
