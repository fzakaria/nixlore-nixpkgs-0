From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adlplug: fix cmake 4 compatibility
Date: Thu, 09 Oct 2025 20:45:42 +0000
Message-ID: <450403.c3387439040@nixpkgs.nixlore.dev>
In-Reply-To: <450403@nixpkgs.nixlore.dev>
References: <450403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450403#issuecomment-3387439040
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a PR upstream for https://github.com/jpcima/ADLplug
However for https://github.com/Wohlstand/libOPNMIDI and https://github.com/Wohlstand/libADLMIDI the fix is already upstream, but hard to add as a patch since there's a lot of commits in the way (so would need multiple patches) and is downloaded as a submodule (not sure I can patch the repo AND multiple git submodules via github patch link)

IMO, we can either :
- Keep `substituteInPlace` for submodules and `fetchpatch` for main repo
- Create custom patches that we vendor for nixpkgs for the submodules
