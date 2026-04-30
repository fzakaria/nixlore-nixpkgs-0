From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-desktop: init at 25.04.9.2-2
Date: Thu, 30 Apr 2026 15:13:20 +0000
Message-ID: <485564.c4353693722@nixpkgs.nixlore.dev>
In-Reply-To: <485564@nixpkgs.nixlore.dev>
References: <485564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485564#issuecomment-4353693722
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

poco is the reason the build [failed](https://github.com/NixOS/nixpkgs/pull/485564/checks?check_run_id=73427505313) on aarch64-linux ofborg. but it might just be flaky tests because it is not broken on master https://hydra.nixos.org/job/nixpkgs/unstable/poco.aarch64-linux

Trying again

@ofborg build collabora-desktop
