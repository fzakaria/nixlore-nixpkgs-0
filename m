From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {rust-bindgen,rustPlatform.bindgenHook}: Reuse clangCompatibleConfig & explicitAbiValue from Clang cc-wrapper
Date: Fri, 20 Nov 2026 23:29:19 +0000
Message-ID: <578047.c7053182385@nixpkgs.nixlore.dev>
In-Reply-To: <578047@nixpkgs.nixlore.dev>
References: <578047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578047#issuecomment-7053182385
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok my gut reaction is that this should not live in cc-wrapper but rather but another attribute on `stdenv.*Platform`, like `config` and such. Somewhere in this area https://github.com/NixOS/nixpkgs/blob/4f160eedc31bab432a2ac66f62a0a1b772babaef/lib/systems/default.nix#L569

clangTarget & clangAbi or something. But I can be convinced otherwise.
