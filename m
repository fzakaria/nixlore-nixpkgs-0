From: "irisfalke" <irisfalke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: 1.6.0 -> 1.6.1
Date: Thu, 30 Oct 2025 02:44:02 +0000
Message-ID: <456715.c3465910554@nixpkgs.nixlore.dev>
In-Reply-To: <456715@nixpkgs.nixlore.dev>
References: <456715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456715#issuecomment-3465910554
X-GitHub-Login: irisfalke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the use_system_vencord.patch [diff](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ve/vesktop/use_system_vencord.patch) is broken due to [upstream changes](https://github.com/Vencord/Vesktop/commit/5734a1d33c00cae1a58d5b2daec6dd45f02fa535#diff-2adec4d4212bc970714e99d2014807329f30839bcdccb12a27bc2aef348f31d7L35) to the `src/main/constants.ts` file. This means that when withSystemVencord is set to true, the derivation fails to be built. Is this something that should be fixed here?
