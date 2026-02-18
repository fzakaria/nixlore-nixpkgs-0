From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: 4.4.3 -> 4.5.0
Date: Wed, 18 Feb 2026 14:14:51 +0000
Message-ID: <491723.r3820150674@nixpkgs.nixlore.dev>
In-Reply-To: <491723@nixpkgs.nixlore.dev>
References: <491723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491723#pullrequestreview-3820150674
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I realized we are not supporting bluetooth.

I don't use bluetooth myself and so I haven't tested, but adding `bluez` to the `runtimeDeps` should be enough for users with a properly configured `hardware.bluetooth.*`.

LGTM otherwise.

Reviewed-by: Gliczy <Gliczy@users.noreply.github.com>
