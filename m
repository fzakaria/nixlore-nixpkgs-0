From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxyromon: init at 0.24.0
Date: Wed, 14 Oct 2026 17:16:17 +0000
Message-ID: <549918.rc4273969059@nixpkgs.nixlore.dev>
In-Reply-To: <549918.patch.7d32a683c000@nixpkgs.nixlore.dev>
References: <549918@nixpkgs.nixlore.dev> <549918.patch.7d32a683c000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549918#discussion_r4273969059
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxyromon/package.nix b/pkgs/by-name/ox/oxyromon/package.nix

```suggestion

```

According to the changelog: `NSP/NSZ support now comes from the [nsz-rs](https://crates.io/crates/nsz-rs) crate instead of the external nsz tool, with a progress bar during (de)compression`

I haven't tested if it works without, but shouldn't need it anymore.
