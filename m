From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkmate-capture: init at 1.3.2
Date: Mon, 02 Mar 2026 13:35:56 +0000
Message-ID: <493358.c3984446243@nixpkgs.nixlore.dev>
In-Reply-To: <493358@nixpkgs.nixlore.dev>
References: <493358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493358#issuecomment-3984446243
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the nixos module, please add at least a basic nixos test to check if the service comes up and exposes the expected metrics at `/api/v1/metrics`. The way the module is right now, I suspect it won't be able to collect anything more than CPU, memory and OS information.

I wrote a test (just to check if the /health and /api/v1/metrics/host are accessible). And fixed the service - you are right, it collects the disk information but not the network.
