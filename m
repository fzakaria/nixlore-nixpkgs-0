From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-08-10
Date: Sun, 17 Aug 2025 20:08:51 +0000
Message-ID: <432489.c3194622999@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489#issuecomment-3194622999
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gst-plugins-rs was not building due to two different errors:

- one was cargo-c patch no longer applying, and
- the other was related to this commit which is was released on 0.14.0: https://github.com/GStreamer/gst-plugins-rs/commit/7d3668a08afc712d9dbcee2268beff67c1269610
