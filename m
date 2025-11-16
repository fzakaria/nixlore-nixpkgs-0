From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: add wayland support to ide
Date: Sun, 16 Nov 2025 14:50:31 +0000
Message-ID: <462061.c3538829083@nixpkgs.nixlore.dev>
In-Reply-To: <462061@nixpkgs.nixlore.dev>
References: <462061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462061#issuecomment-3538829083
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all I know is that it didn't start before and with this change it works. 
I locally bumped to the latest version that boasts qt6 compatibility https://github.com/supercollider/supercollider/releases/tag/Version-3.14.0, to check if this would help remove the qtwayland from buildInputs and it does (and the soft works). 
shall I just update the package instead ? It doesn't have any maintainer.
