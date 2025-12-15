From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_linux-rt=5Flatest_6.6.112_=E2=86=92_6.18.1?=
Date: Mon, 15 Dec 2025 15:53:18 +0000
Message-ID: <470782.c3656377901@nixpkgs.nixlore.dev>
In-Reply-To: <470782@nixpkgs.nixlore.dev>
References: <470782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470782#issuecomment-3656377901
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought that the patches were merged into mainline in 6.12

EDIT: @r-ryantm reports

```
linux-rt_latest 6.6.87-rt54 -> 6.14.0.rt3.arch1 https://repology.org/project/linux-rt/versions
attrpath: linux-rt_latest
Checking auto update branch...
No auto update branch exists
[version] 
[version] generic version rewriter does not support multiple hashes
[rustCrateVersion] 
[rustCrateVersion] No cargoSha256 or cargoHash found
[golangModuleVersion] 
[golangModuleVersion] Not a buildGoModule package with vendorSha256 or vendorHash
[npmDepsVersion] 
[npmDepsVersion] No npmDepsHash
[updateScript] 
[updateScript] skipping because derivation has no updateScript
The diff was empty after rewrites.
```

https://nixpkgs-update-logs.nix-community.org/linux-rt_latest/2025-07-19.log

I'm really curious about this because everything (and I do mean everything: audio, launching applications, typing, loading webpages, sshing into a machine running the kernel, etc...) is _noticeably_ smoother on the 6.6 RT kernel. This is not unexpected as I do have an automatic nice daemon, but _is_ unexpected because everyone says that you'll have performance loss, which I have not noticed at all. I want to figure out if this improvement is a result of a regression between 6.6 and the latest kernel or because of PREEMPT_RT.
