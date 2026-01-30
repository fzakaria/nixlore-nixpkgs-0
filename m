From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eden: init at 0.1.1
Date: Fri, 30 Jan 2026 15:49:55 +0000
Message-ID: <485097.c3824409748@nixpkgs.nixlore.dev>
In-Reply-To: <485097@nixpkgs.nixlore.dev>
References: <485097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485097#issuecomment-3824409748
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dynamic and oaknut at least in my understanding is used for arm devices

Dynarmic is always necessary because it's used to emulate Switch CPU
 
> it might be possible to get the package running for darwin or linux arm devices.

I've actually built it on aarch64-linux but it segfaults when trying to launch anything. Upstream publishes experimental macOS builds so it's probably possible if someone is interested.
