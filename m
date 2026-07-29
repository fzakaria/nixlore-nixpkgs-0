From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add `doc` output
Date: Wed, 29 Jul 2026 15:37:34 +0000
Message-ID: <546883.r4809927067@nixpkgs.nixlore.dev>
In-Reply-To: <546883@nixpkgs.nixlore.dev>
References: <546883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546883#pullrequestreview-4809927067
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks good to me, although I wonder if an even better solution would be to not build the documentation at all for `systemdMinimal`, e.g. by restoring the `withDocumentation` parameter and changing the build configuration at https://github.com/NixOS/nixpkgs/pull/546883/files#diff-a284772b505bd573f834b58591d380128545257d9e02601dbe112548526c8710R538
