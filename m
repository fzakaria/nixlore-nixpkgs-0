From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: pass destination and make it overridable; restructure with `stdenvNoCC.mkDerivation`
Date: Sun, 26 Apr 2026 16:40:50 +0000
Message-ID: <458888.c4322501642@nixpkgs.nixlore.dev>
In-Reply-To: <458888@nixpkgs.nixlore.dev>
References: <458888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458888#issuecomment-4322501642
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin builders seems to suffer from OOM quite often when building mass-rebuild changes.
