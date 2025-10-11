From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: fix build against CMake >= 3.5
Date: Sat, 11 Oct 2025 08:44:16 +0000
Message-ID: <449868.c3393072540@nixpkgs.nixlore.dev>
In-Reply-To: <449868@nixpkgs.nixlore.dev>
References: <449868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449868#issuecomment-3393072540
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple fix isn't enough

```
       > * Stk Mallets                 : not found, please install libstk0-dev (or similar) ;if you require the Mallets instrument
       > * VST-instrument hoster       : not found, please install (lib)wine-dev (or similar) - 64 bit systems additionally need gcc-multilib and g++-multilib
       > * VST-effect hoster           : not found, please install (lib)wine-dev (or similar) - 64 bit systems additionally need gcc-multilib and g++-multilib

```
