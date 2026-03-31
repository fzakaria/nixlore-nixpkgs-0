From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Tue, 31 Mar 2026 20:41:14 +0000
Message-ID: <464575.c4165381321@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-4165381321
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is asking us to wait until https://github.com/dotnet/sdk/pull/52665

> Triage: We don't think it makes sense to add an SDK ROOT in the host itself and in the SDK, we think that value makes sense pointing to dotnet.dll which isn't what you need here. We're not sure this is currently a viable path forward for this but we are exploring some options similar to this in #52665. At this time, I don't think we're going to take this PR and I wonder if nix can build a patch on top of our SDK for this while we figure out our plans for 52665?
