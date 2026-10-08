From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Thu, 08 Oct 2026 13:07:55 +0000
Message-ID: <537215.c6060563625@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-6060563625
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed against the official 2.26454.2 amd64 package: `readelf -d` on `claude-native-binding.node` lists `libpipewire-0.3.so.0` in `DT_NEEDED`. Adding `pipewire` to the arguments and `buildInputs` is needed for that version. The PR currently still pins 1.26832.0.
