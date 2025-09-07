From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-tools: added meta.mainProgram to dockerTools.streamLayeredImage
Date: Sun, 07 Sep 2025 22:09:20 +0000
Message-ID: <439374.c3264102376@nixpkgs.nixlore.dev>
In-Reply-To: <439374@nixpkgs.nixlore.dev>
References: <439374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439374#issuecomment-3264102376
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely fair. I still have a couple failing tests that im working on a fix for. Is there a smaller fix that would enable lib.getExe in the same way as I do here? I was thinking about special casing docker over in that module but it felt very clunky.
