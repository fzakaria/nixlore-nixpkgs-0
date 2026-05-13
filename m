From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor update to 1.0 on 25.11 stuck on CI checks
Date: Wed, 13 May 2026 14:09:47 +0000
Message-ID: <519755.c4441852117@nixpkgs.nixlore.dev>
In-Reply-To: <519755@nixpkgs.nixlore.dev>
References: <519755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519755#issuecomment-4441852117
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for closing the other ticket before understanding the request fully. The zed-editor package hasn't received stable backports since https://github.com/NixOS/nixpkgs/pull/478027 - none of the later updates has a `backport-release-25.11` label. The `25.11` channel is still on `0.218.6` and not on `0.233.10`. I'm not sure who decides on the stable version policy for each package in NixOS, but the missing backports look intentional. Maybe just nobody asked for it explicitly yet.

I don't think it has anything to do with the Darwin builders of the CI being the bottleneck. Do you have proof this is blocking the backport?

Maybe a question for the package maintainers (@GaetanLepage @niklaskorz).

(I still think this is working as intended, with just no backports planned since https://github.com/NixOS/nixpkgs/pull/480332)
