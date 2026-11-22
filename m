From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: 32.2.2 -> 33.0.3, update & fix plugins with OBS 33
Date: Sun, 22 Nov 2026 14:20:38 +0000
Message-ID: <591735.c7080473419@nixpkgs.nixlore.dev>
In-Reply-To: <591735@nixpkgs.nixlore.dev>
References: <591735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591735#issuecomment-7080473419
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`obs-studio-plugins.distroav` failure is the existing ndi-6 source-hash problem (#437690): the NDI SDK download no longer matches its pinned hash, so distroav never gets built.

distroav itself built correctly against OBS 33 on x86_64-linux on the community builder, since that builder still had a cached copy of the NDI SDK download.
