From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fex-emu: dependencies of guest thunk libs not linked properly
Date: Sat, 25 Apr 2026 12:48:57 +0000
Message-ID: <513303.c4319645669@nixpkgs.nixlore.dev>
In-Reply-To: <513303@nixpkgs.nixlore.dev>
References: <513303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513303#issuecomment-4319645669
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~https://github.com/NixOS/nixpkgs/commit/6dc6e5d954a5bd8f037f771cca3cffdfda7861da fixes the thunks not having DT_NEEDED~~ nevermind it just needs `-lstdc++` in the toolchain linker flags

For the RPATH will probably have to patchelf them
