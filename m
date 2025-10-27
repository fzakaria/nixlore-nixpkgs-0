From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add externalPath
Date: Mon, 27 Oct 2025 09:27:35 +0000
Message-ID: <447832.r3303994371@nixpkgs.nixlore.dev>
In-Reply-To: <447832@nixpkgs.nixlore.dev>
References: <447832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447832#pullrequestreview-3303994371
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The name `externalPath` is probably fine. `nonStorePath` is more explicit but also a bit verbose.

Can you add the suggested warning to the docs? Also as an inline comment above the type.
We don't want people secrets to end up in the store; we should be very clear what this type guarantees.

After that could you squash your commits? I think we can merge it then.
