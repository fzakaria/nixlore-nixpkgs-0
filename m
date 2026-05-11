From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 150.0.1-1 -> 150.0.2-1
Date: Mon, 11 May 2026 15:30:49 +0000
Message-ID: <518061.c4422151303@nixpkgs.nixlore.dev>
In-Reply-To: <518061@nixpkgs.nixlore.dev>
References: <518061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518061#issuecomment-4422151303
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to reproduce the issue with your custom preferences. You could look into the upstream issue if you have the time, but upstream only changed the build between version `150.0-1` and `150.0.1-1`. Your preferences seem to work fine on both versions. They only break on `150.0.2-1`, which is odd. My suggestion is to use the non `-bin` package since it's the main supported one. The `-bin` package only really serves as a reference for me right now.
