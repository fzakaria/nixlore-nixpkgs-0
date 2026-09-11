From: "elafarge" <elafarge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve: fix source hash
Date: Fri, 11 Sep 2026 18:46:49 +0000
Message-ID: <562336.c5639162635@nixpkgs.nixlore.dev>
In-Reply-To: <562336@nixpkgs.nixlore.dev>
References: <562336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562336#issuecomment-5639162635
X-GitHub-Login: elafarge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amarshall  Indeed, studio had the same hash mismatch issue. I just pushed the new hash for studio to this branch too (initially in a squashed commit but then I realized one commit per modified package would probably be more in line with the CONTRIBUTING guidelines), we should be good now.
