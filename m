From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colm: enable strictDeps, __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 12:41:14 +0000
Message-ID: <595626.c7438139657@nixpkgs.nixlore.dev>
In-Reply-To: <595626@nixpkgs.nixlore.dev>
References: <595626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595626#issuecomment-7438139657
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix store make-content-addressed before/
rewrote '/nix/store/5n6imr86jskfwff8phkxbps1vvwbfd5h-colm-0.13.0.7' to '/nix/store/77f7vm5s8pljz37np3qif9f7v0jrl33p-colm-0.13.0.7'
$ nix store make-content-addressed after/
rewrote '/nix/store/zc7j1dqzhi3dq185jp9aw9vznrc0jqbi-colm-0.13.0.7' to '/nix/store/qrfwpqfkaybaz7hb36rw7fcj8sz13rf6-colm-0.13.0.7'
```

Looking at diffoscope, the changes seem similar to what I see for https://github.com/NixOS/nixpkgs/pull/597600 (which is colm-adjacent).
