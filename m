From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olive-editor: fix build
Date: Thu, 06 Nov 2025 20:06:35 +0000
Message-ID: <452190.rc2500651456@nixpkgs.nixlore.dev>
In-Reply-To: <452190.patch.8259d2c7928b@nixpkgs.nixlore.dev>
References: <452190@nixpkgs.nixlore.dev> <452190.patch.8259d2c7928b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452190#discussion_r2500651456
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olive-editor/package.nix b/pkgs/by-name/ol/olive-editor/package.nix

Could you also fix the version according to [`pkgs/README.md`'s *Versioning* section](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)?


```suggestion
  version = "0.1.2-unstable-2023-06-12";
```

In the mean time, does it help if we bump the version to [0.2.0-nightly](https://github.com/olive-editor/olive/releases)?
