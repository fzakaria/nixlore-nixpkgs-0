From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.4.0 -> 1.7.0 (linux), 1.7.1 (darwin)
Date: Tue, 25 Aug 2026 18:05:32 +0000
Message-ID: <544808.rc3855820320@nixpkgs.nixlore.dev>
In-Reply-To: <544808.patch.05f5f21c4308@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev> <544808.patch.05f5f21c4308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808#discussion_r3855820320
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastmail-desktop/linux.nix b/pkgs/by-name/fa/fastmail-desktop/linux.nix

```suggestion
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ (lib.getLib stdenv.cc.cc) ]}" \
```

Need this, otherwise it segfaults on x86_64-linux
