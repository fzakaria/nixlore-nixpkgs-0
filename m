From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: point meson's ukify pefile probe at the runtime python
Date: Sat, 25 Apr 2026 01:00:51 +0000
Message-ID: <506081.c4317295269@nixpkgs.nixlore.dev>
In-Reply-To: <506081@nixpkgs.nixlore.dev>
References: <506081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506081#issuecomment-4317295269
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, I've got this: https://github.com/NixOS/nixpkgs/compare/staging...ElvishJerricco:nixpkgs:push-rszpynsuwwsn#diff-a284772b505bd573f834b58591d380128545257d9e02601dbe112548526c8710R376

I think it is correct, but requires a patch to systemd since it's using meson wrong. But that patch should probably be upstream. Do we want the patch? Obviously we should submit it upstream, but do we merge the patch in nixpkgs before it's merged upstream? @nikstur?
