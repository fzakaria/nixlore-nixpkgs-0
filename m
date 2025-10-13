From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add sslEcdhCurve option
Date: Mon, 13 Oct 2025 22:40:54 +0000
Message-ID: <436027.c3399286601@nixpkgs.nixlore.dev>
In-Reply-To: <436027@nixpkgs.nixlore.dev>
References: <436027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436027#issuecomment-3399286601
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback!  I changed the pull-request to implement `sslEcdhCurve` as an option that defaults to the value from `recommendedTlsSettings`.  While changing this I noticed that it is consistent with the existing `sslCiphers` option.
