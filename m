From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: 11.1.0 -> 11.2.0
Date: Wed, 15 Jul 2026 11:48:25 +0000
Message-ID: <541266.c4980177654@nixpkgs.nixlore.dev>
In-Reply-To: <541266@nixpkgs.nixlore.dev>
References: <541266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541266#issuecomment-4980177654
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested .zim archives support, but peazip still fails to open them. I suspect it's either an upstream bug or we need to implement additional backend/plugin support. What do you think, @auroraanna, should we merge this version bump now? I can investigate and fix .zim support in a follow-up PR.
