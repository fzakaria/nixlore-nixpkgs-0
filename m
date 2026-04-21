From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: fix cross
Date: Tue, 21 Apr 2026 12:59:31 +0000
Message-ID: <511549.c4288708923@nixpkgs.nixlore.dev>
In-Reply-To: <511549@nixpkgs.nixlore.dev>
References: <511549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511549#issuecomment-4288708923
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cab404 Might need to revert this, needs more testing. I looked at the result and couldn't find the .so that chelper produced being copied over to the result for some reason, can just fix that in a new PR real quick if it's that easy.
