From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Set connection timeout of 3s for faster tests
Date: Wed, 03 Jun 2026 20:13:41 +0000
Message-ID: <525893.c4616330099@nixpkgs.nixlore.dev>
In-Reply-To: <525893@nixpkgs.nixlore.dev>
References: <525893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525893#issuecomment-4616330099
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree the timeout is quite long, but i am also slightly worried about test stability if we do it too short. We need to run these on potentially overloaded builders, and the success case should still reliably succeed. I'll do some testing and torture my underpowered builder to try and make this fail. If i can, we may have to go to 5-10sec. If this is stable, then sure.
