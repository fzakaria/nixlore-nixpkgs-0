From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.lerobot: unbreak tests on darwin
Date: Sun, 21 Jun 2026 21:49:09 +0000
Message-ID: <533703.c4763391494@nixpkgs.nixlore.dev>
In-Reply-To: <533703@nixpkgs.nixlore.dev>
References: <533703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533703#issuecomment-4763391494
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have sandbox on and am confused, marking draft to investigate more later. 😨

I would recommend to just set `__darwinAllowLocalNetworking` and move on. It failing on my system my just be because of conflicting processes.
