From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dioxus-cli: broken at runtime, missing wasm-bindgen-cli dependency
Date: Sat, 10 Jan 2026 00:10:48 +0000
Message-ID: <478566.c3731098373@nixpkgs.nixlore.dev>
In-Reply-To: <478566@nixpkgs.nixlore.dev>
References: <478566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478566#issuecomment-3731098373
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some context here, in the past nixpkgs only provided 1 version of the wasm-bindgen-cli. It was unlikely to be the version needed by Dioxus, so it was decided to leave it to the end user to install the correct version themselves.
> 
> Currently the version we need is available (i.e. v0.2.106), though I'm not sure if it will be available long term or not. Assuming the wasm-bindgen-cli maintainers are happy to keep a compatible version available, I'm fine with bundling it directly.

Since nixpkgs now maintains multiple versioned `wasm-bindgen-cli` packages (there are currently 7 versions in-tree, including one in unstable), I think it's reasonable to bundle it. If the required version changes in a future `dioxus-cli` update, we can add the new version alongside the existing ones.
