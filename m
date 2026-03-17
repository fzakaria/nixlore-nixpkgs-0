From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bpftrace: 0.24.2 -> 0.25.0
Date: Tue, 17 Mar 2026 05:24:29 +0000
Message-ID: <500268.rc2944463349@nixpkgs.nixlore.dev>
In-Reply-To: <500268.rc2938501992@nixpkgs.nixlore.dev>
References: <500268@nixpkgs.nixlore.dev> <500268.rc2938501992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500268#discussion_r2944463349
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bpf.nix b/nixos/tests/bpf.nix
> @@ -34,12 +34,12 @@
>          "    printf(\"tgid: %d\\n\", ((struct task_struct*) curtask)->tgid); exit() "
>          "}'"))
>      # module BTF (bpftrace >= 0.17)
> -    # test is currently disabled on aarch64 as kfunc does not work there yet

Sorry, I must have missed the github notification for your PR.

I've pulled the ulimit changes.
