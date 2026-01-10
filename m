From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s_1_35: init at 1.35.0+k3s1
Date: Sat, 10 Jan 2026 10:47:52 +0000
Message-ID: <477570.c3732407456@nixpkgs.nixlore.dev>
In-Reply-To: <477570@nixpkgs.nixlore.dev>
References: <477570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477570#issuecomment-3732407456
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wrmilling I think you ran into the broken thing because `nixosTests.k3s_1_35` isn't an attr, you probably meant to build `k3s_1_35.tests`.
