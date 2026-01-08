From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mstpd: 0.0.8 -> 0.1.0 (fixes nixosTests.containers-restart_networking)
Date: Thu, 08 Jan 2026 22:16:39 +0000
Message-ID: <476636.c3726064811@nixpkgs.nixlore.dev>
In-Reply-To: <476636@nixpkgs.nixlore.dev>
References: <476636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476636#issuecomment-3726064811
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The bridge-stp and mstp_restart scripts will not work at all [...]

I've just looked at the version we've got currently packaged, 0.0.8, and those scripts are present there as well, similarly broken:

https://github.com/mstpd/mstpd/blob/03b5ebaa53fc5d2d47617de1e40d8180d18dd506/bridge-stp.in

... so it seems that either they are never getting invoked or the whole functionality has been broken for a long time; interesting.
