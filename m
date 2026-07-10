From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equibop: fix missing pipewire, libpulseaudio and glib libraries at runtime
Date: Fri, 10 Jul 2026 13:17:50 +0000
Message-ID: <540279.c4935729794@nixpkgs.nixlore.dev>
In-Reply-To: <540279@nixpkgs.nixlore.dev>
References: <540279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540279#issuecomment-4935729794
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds the same `lib.getLib stdenv.cc.cc`, so if we can isolate it to GCC, I'd avoid adding other dependencies.
