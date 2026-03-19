From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document systemd-nspawn test containers
Date: Thu, 19 Mar 2026 12:18:07 +0000
Message-ID: <479968.c4089733931@nixpkgs.nixlore.dev>
In-Reply-To: <479968@nixpkgs.nixlore.dev>
References: <479968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479968#issuecomment-4089733931
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, it seems like something else got worse by this merge? https://hydra.nixos.org/build/324391570/nixlog/2/tail

Huh, didn't see that coming (and the CI didn't catch it either ...). Anyways, here's my fix for the errors that I'm seeing in the log: #501294.
