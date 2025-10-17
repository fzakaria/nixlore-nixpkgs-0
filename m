From: "netthier" <netthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use default python3 for kluctl
Date: Fri, 17 Oct 2025 10:14:52 +0000
Message-ID: <452519.c3414804404@nixpkgs.nixlore.dev>
In-Reply-To: <452519@nixpkgs.nixlore.dev>
References: <452519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452519#issuecomment-3414804404
X-GitHub-Login: netthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Hmmm, I wonder if something has changed about the embedded Python in recent kluctl versions. I removed the whole Python dependency and the wrapping with `KLUCTL_USE_SYSTEM_PYTHON`, and it still works...
This used to not be the case, but maybe I'm just building it incorrectly :thinking:~~ 

Ah no this is just my `nix-ld` setup, I knew this was too good to be true :(
