From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/clamav: clamdscan.service: Main process exited, code=exited, status=2/INVALIDARGUMENT when scanning Not supported file type
Date: Sun, 08 Nov 2026 15:09:58 +0000
Message-ID: <560149.c6723156096@nixpkgs.nixlore.dev>
In-Reply-To: <560149@nixpkgs.nixlore.dev>
References: <560149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560149#issuecomment-6723156096
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, essentially bypassing any errors, which is suboptimal..
I dont know, another solution would be to ask clamd to change its behavior altogrther, which is probably unlilely to be materialized any time soon, shrug:/

(For some context, I gave up trying to do scan, felt it was more meaningful to trigger them myself rather run periodically (and to bypass the service failure, I would avoid strong systemd dependencies to other services, only week dependencies))
