From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scion: remove activation script
Date: Mon, 22 Dec 2025 16:14:03 +0000
Message-ID: <473319.c3682764060@nixpkgs.nixlore.dev>
In-Reply-To: <473319@nixpkgs.nixlore.dev>
References: <473319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473319#issuecomment-3682764060
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just manually tested this change on top of `43310164e47bc4fb45dcbf9506689bcbbb9dcb53` when the applications actually accessed this socket, so I'm confident it shouldn't cause any issues.
