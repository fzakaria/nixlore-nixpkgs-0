From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rido: init at 0.7.0
Date: Mon, 23 Mar 2026 21:23:34 +0000
Message-ID: <501576.c4113795242@nixpkgs.nixlore.dev>
In-Reply-To: <501576@nixpkgs.nixlore.dev>
References: <501576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501576#issuecomment-4113795242
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like the JSON response from Microsoft's API can't be parsed correctly at the moment. Or did I do something wrong?

Oh indeed. This is an upstream bug. I've reported it and the maintainer quickly fixed it via https://github.com/lj3954/rido/commit/a731341207d5886b43322a0f5b46692ad9a2a739
