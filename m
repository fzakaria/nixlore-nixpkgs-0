From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Sun, 06 Dec 2026 16:32:43 +0000
Message-ID: <598096.c7460819162@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7460819162
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my understanding, tailscale is/was working on PQC compat, and was in a position where that project (by itself) needs to make changes to its own code base to accommodate PQC. I *believe* (correct me if i am wrong) wireguard is first and foremost a linux kernel module, and tailscale only uses features wireguard already has. Whether something needs to happen in the linux kernel (or somewhere else i am unfamiliar with) to make wireguard itself do PQC, do let me know - this list is most definitely not complete.
