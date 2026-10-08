From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openapv: 0.2.1.3 -> 1.1.2.0
Date: Thu, 08 Oct 2026 02:46:07 +0000
Message-ID: <571443.rc4214080847@nixpkgs.nixlore.dev>
In-Reply-To: <571443.patch.988907011abd@nixpkgs.nixlore.dev>
References: <571443@nixpkgs.nixlore.dev> <571443.patch.988907011abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571443#discussion_r4214080847
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapv/package.nix b/pkgs/by-name/op/openapv/package.nix

```suggestion
  doCheck = true;

  passthru = {
    tests = { inherit ffmpeg-headless; };
    updateScript = nix-update-script { };
  };
```
not related to this pr, so skip if you want, but testing thing that should hopefully help in the future.
