From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/matrix-authentication-service: fix extra config file loading
Date: Fri, 03 Jul 2026 16:11:44 +0000
Message-ID: <537261.c4877929481@nixpkgs.nixlore.dev>
In-Reply-To: <537261@nixpkgs.nixlore.dev>
References: <537261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537261#issuecomment-4877929481
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:facepalm: 

Yeah I think I misread how `extraConfigFiles` and the credentials-option related. My mistake, apologies.

Feel free to steal the envsubst part (and perhaps also the change to the test such that this code-path is covered).
