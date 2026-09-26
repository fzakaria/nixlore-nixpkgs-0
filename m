From: "Valerie9686" <Valerie9686@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sat, 26 Sep 2026 10:58:17 +0000
Message-ID: <541813.c5845675388@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5845675388
X-GitHub-Login: Valerie9686
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~hey uhm tebriel this pr seems to have broken the `audiomuseai` plugin:~~
```sh
error: Refusing to evaluate package 'audiomuseai-8' in /nix/store/2s013d7g7sna6rls7nk0yy8343h6mdiw-source/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix:21 because it is not available on the requested hostPlatform:
         hostPlatform.system = "x86_64-linux"
         package.meta.platforms = [
           "wasm64-wasip1"
           "wasm32-wasip1"
         ]
         package.meta.badPlatforms = [ ]
```

~~or is this expected and I should add `wasm64-wasip1` as a supported platform?~~

for future readers: RTFM moment: https://github.com/NixOS/nixpkgs/pull/541813/changes#r3670060949
