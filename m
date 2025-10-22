From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ChowKick: fix build with cmake 4
Date: Wed, 22 Oct 2025 20:23:13 +0000
Message-ID: <453577.c3434089812@nixpkgs.nixlore.dev>
In-Reply-To: <453577@nixpkgs.nixlore.dev>
References: <453577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453577#issuecomment-3434089812
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien Yes, unfortunately the standalone version (the binary you tried to run) has been broken for a while now.
Not sure when it started or what causes it.
Fortunately, 99% of people will not need that and will use the plugin version instead, usually inside a DAW (Digital Audio Workstation).
You can test with: ``carla-single vst3 /nix/store/gbkds270gbrnjjxdl1dws20pqdkq8xag-chow-kick-1.2.0/lib/vst3/ChowKick.vst3/`` (Change the store path as needed).
The binary ``carla-single`` can be installed with: ``nix profile add nixpkgs#carla``.
