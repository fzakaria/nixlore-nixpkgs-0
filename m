From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] fira: correct references from 'bboxtype' to 'carrois'
Date: Tue, 16 Dec 2025 00:29:49 +0000
Message-ID: <471201.c3658159521@nixpkgs.nixlore.dev>
In-Reply-To: <471201@nixpkgs.nixlore.dev>
References: <471201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471201#issuecomment-3658159521
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Outputs on 25.11 and HEAD are identical (modulo hash changes in the symlinks for `fira`).

```
> diffoscope  /nix/store/yvkw9p3hcj84grc99yy2gkr52r6iw4qh-fira-go-1.001 /nix/store/lazqiyayg4ws0gl8n5j4a2ci98k80yny-fira-go-1.001
> diffoscope /nix/store/iims05nanj49iwpar8gx503jvhp39bqv-fira-mono-3.2 /nix/store/iims05nanj49iwpar8gx503jvhp39bqv-fira-mono-3.2
> diffoscope /nix/store/529hxicd16p4f41yrx4479hfzdd1d57n-fira-sans-4.301 /nix/store/j95k1i42gxfdpyfspkipb30fjk9ky01n-fira-sans-4.301
> diffoscope /nix/store/zhs9xbi456qh4zxjp1vkpf1vyw43321n-fira-4.301 /nix/store/53fnz8ka1aclifx8669ggcwg9l79qhg6-fira-4.301  --diff-mask '/nix/store/[0-9a-z]{32}-fira-[^/]*/'
```
