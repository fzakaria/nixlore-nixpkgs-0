From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: link libxcrypt when not using PAM
Date: Sun, 08 Nov 2026 03:21:42 +0000
Message-ID: <584802.c6716655150@nixpkgs.nixlore.dev>
In-Reply-To: <584802@nixpkgs.nixlore.dev>
References: <584802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584802#issuecomment-6716655150
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we always include libxcrypt? It's possible for users to use the standard version (built with PAM) and set UsePAM to false.
