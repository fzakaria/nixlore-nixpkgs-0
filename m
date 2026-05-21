From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: fix GPU monitoring
Date: Thu, 21 May 2026 00:37:14 +0000
Message-ID: <522405.c4503771464@nixpkgs.nixlore.dev>
In-Reply-To: <522405@nixpkgs.nixlore.dev>
References: <522405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522405#issuecomment-4503771464
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take a look at #508090
We need to disable PrivateDevices only if they are needed, else let it be enabled!
