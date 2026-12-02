From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tsidp: add advertiseTags/loginServer options
Date: Wed, 02 Dec 2026 16:40:30 +0000
Message-ID: <596336.c7352299743@nixpkgs.nixlore.dev>
In-Reply-To: <596336@nixpkgs.nixlore.dev>
References: <596336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596336#issuecomment-7352299743
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The login-server option is already validated in the upstream source code, and allows http:// urls

Ok but that will only fire at activation time, not during evaluation. Checking for https:// or http:// prefix will block incorrect configuration at evaluation time

>Is an assertion better or should it be a strMatching rule on the option type?

strMatching is fine, as long as incorrect values get rejected at evaluation
