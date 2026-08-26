From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfp: enable __structuredAttrs
Date: Wed, 26 Aug 2026 06:27:46 +0000
Message-ID: <556635.c5421473648@nixpkgs.nixlore.dev>
In-Reply-To: <556635@nixpkgs.nixlore.dev>
References: <556635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556635#issuecomment-5421473648
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related thread: https://github.com/NixOS/nixpkgs/pull/551647

Verified cuda change safety with `nix store make-content-addressed`:
```
rewrote '/nix/store/ag4spkykn0dj8qvk787c4qd21v4lczff-zfp-1.0.1' to '/nix/store/0r3gvkb1s04480ghfiyqrf6n1cy17gz3-zfp-1.0.1'
rewrote '/nix/store/0aq84xwqk8m368y7is48l9v00d2wf8qy-zfp-1.0.1' to '/nix/store/0r3gvkb1s04480ghfiyqrf6n1cy17gz3-zfp-1.0.1'
```

Sorry for delay, @SFrijters . Work done here. Will keep the `cudatoolkit` stuff separate in that PR (will rebase after this is merged).
