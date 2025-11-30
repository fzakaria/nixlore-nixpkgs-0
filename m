From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openobserve
Date: Sun, 30 Nov 2025 21:58:54 +0000
Message-ID: <466672.c3593580834@nixpkgs.nixlore.dev>
In-Reply-To: <466672@nixpkgs.nixlore.dev>
References: <466672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466672#issuecomment-3593580834
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chatgpt says we need:

```
RUSTFLAGS="-C target-feature=+aes,+sse2"
```

Wonder if this will break any platforms. Will try creating a PR as time permits :-)
