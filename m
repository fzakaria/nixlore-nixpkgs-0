From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] vapoursynth: 73 -> 82
Date: Wed, 07 Oct 2026 07:04:58 +0000
Message-ID: <571200.c6032808113@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200#issuecomment-6032808113
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's currently failing with
```
VapourSynth encountered a fatal error: Failed to load /nix/store/kqs5hbg4x5qml2620g0d7qa0784lgdb2-python3-3.14.7-env/lib/python3.14/site-packages/vapoursynth/libvapoursynthfilters.so with error: Failed to load /nix/store/kqs5hbg4x5qml2620g0d7qa0784lgdb2-python3-3.14.7-env/lib/python3.14/site-packages/vapoursynth/libvapoursynthfilters.so. Error given: /nix/store/kqs5hbg4x5qml2620g0d7qa0784lgdb2-python3-3.14.7-env/lib/python3.14/site-packages/vapoursynth/libvapoursynthfilters_avx2.so: undefined symbol: _Z30vs_generic_3x3_min_byte_avx512PKvlPvlPK17vs_generic_paramsjj
terminate called after throwing an instance of 'VSException'
  what():  Failed to load /nix/store/kqs5hbg4x5qml2620g0d7qa0784lgdb2-python3-3.14.7-env/lib/python3.14/site-packages/vapoursynth/libvapoursynthfilters.so. Error given: /nix/store/kqs5hbg4x5qml2620g0d7qa0784lgdb2-python3-3.14.7-env/lib/python3.14/site-packages/vapoursynth/libvapoursynthfilters_avx2.so: undefined symbol: _Z30vs_generic_3x3_min_byte_avx512PKvlPvlPK17vs_generic_paramsjj
```
but at least it builds and loading the python module works.
