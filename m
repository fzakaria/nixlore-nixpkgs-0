From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: isolate and clean containers with cgroup v2
Date: Sun, 06 Dec 2026 21:04:21 +0000
Message-ID: <595905.rc4818841356@nixpkgs.nixlore.dev>
In-Reply-To: <595905.patch.fe747fad019f@nixpkgs.nixlore.dev>
References: <595905@nixpkgs.nixlore.dev> <595905.patch.fe747fad019f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595905#discussion_r4818841356
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -199,6 +199,7 @@ in
>      console-log = runTest ./nixos-test-driver/console-log.nix;
>      containers = runTest ./nixos-test-driver/containers.nix;
>      nspawn-interactive = runTest ./nixos-test-driver/nspawn-interactive.nix;
> +    nspawn-cgroup = runTest ./nspawn-cgroup.nix;

Please move the file into the `nixos-test-driver` subdir just like the rest of these tests.
