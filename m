From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wyoming-faster-whisper: fails to start do to no usable temp dir
Date: Tue, 19 Aug 2025 08:45:07 +0000
Message-ID: <434939.c3199818586@nixpkgs.nixlore.dev>
In-Reply-To: <434939@nixpkgs.nixlore.dev>
References: <434939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434939#issuecomment-3199818586
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interessing setting `PrivateTmp` on the unit seams to fix the issue, but isn't this already the case with PrivateUser?
