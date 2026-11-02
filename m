From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: t3code: built-in browser reports missing Chrome libraries
Date: Mon, 02 Nov 2026 20:00:14 +0000
Message-ID: <582297.c6587105463@nixpkgs.nixlore.dev>
In-Reply-To: <582297@nixpkgs.nixlore.dev>
References: <582297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582297#issuecomment-6587105463
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eduardz1 In the meantime, someone else opened up #582335. It should address this by packaging T3’s pinned browser with its required libraries and patching it for NixOS. T3 will use that browser directly instead of the downloaded copy. Could you test the PR and confirm that previews work?
