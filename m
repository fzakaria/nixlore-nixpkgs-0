From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: fix nested lists of paths for symlinkJoin
Date: Sun, 29 Nov 2026 07:35:57 +0000
Message-ID: <593647.r6101928686@nixpkgs.nixlore.dev>
In-Reply-To: <593647@nixpkgs.nixlore.dev>
References: <593647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593647#pullrequestreview-6101928686
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

it wasn't immediately obvious to me that `mpv-unwrapped.all` was a list:

```
:p mpv-unwrapped.all
[
  «derivation /nix/store/z3n9gkg511cid7dxks5qwhnpwfl78rvc-mpv-0.42.0.drv»
  «derivation /nix/store/z3n9gkg511cid7dxks5qwhnpwfl78rvc-mpv-0.42.0.drv»
  «derivation /nix/store/z3n9gkg511cid7dxks5qwhnpwfl78rvc-mpv-0.42.0.drv»
  «derivation /nix/store/z3n9gkg511cid7dxks5qwhnpwfl78rvc-mpv-0.42.0.drv»
]
```

and this PR is just un-nesting

Reviewed-by: ethancedwards8 <ethancedwards8@users.noreply.github.com>
