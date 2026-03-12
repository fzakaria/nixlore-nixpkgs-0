From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-bindgen/rustPlatform.bindgenHook: Missing target triplet (& ABI) fixes from CC wrapper
Date: Thu, 12 Mar 2026 09:31:40 +0000
Message-ID: <473862.c4045248052@nixpkgs.nixlore.dev>
In-Reply-To: <473862@nixpkgs.nixlore.dev>
References: <473862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473862#issuecomment-4045248052
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far we have considered it the responsibility of the build system to pass target flags to bindgen (hence us setting this up in the Meson cross file), rather than the wrapper.  From memory quite a lot of thought went into doing it that way and I proposed doing it in the bindgen wrapper initially.
