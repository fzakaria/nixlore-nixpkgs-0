From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkYaziPlugin: Allow to specify dependencies
Date: Sun, 19 Apr 2026 09:52:48 +0000
Message-ID: <511091.c4275643019@nixpkgs.nixlore.dev>
In-Reply-To: <511091@nixpkgs.nixlore.dev>
References: <511091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511091#issuecomment-4275643019
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea as well. For propagating deps to the final closure [something like this](https://github.com/NixOS/nixpkgs/pull/511332) would probably be sufficient. But if we want to make plugins truly self-contained*, we may have to figure out a way to wrap them, as [described before](https://github.com/NixOS/nixpkgs/issues/511091#issuecomment-4274514477).

*: because different plugins may need different versions of the same dependencies
