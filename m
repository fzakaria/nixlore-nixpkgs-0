From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdtoolkit_3: 3.5.0 -> 3.6.0
Date: Sun, 09 Nov 2025 16:37:47 +0000
Message-ID: <459983.r3440125994@nixpkgs.nixlore.dev>
In-Reply-To: <459983@nixpkgs.nixlore.dev>
References: <459983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459983#pullrequestreview-3440125994
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We have separate `gdtoolkit_3` and `gdtoolkit_4` packages, so it doesn't make sense to update `gdtoolkit_3` to v4.5.0. To fix the Hydra failure, it should be sufficient to disable some more tests, at least at first glance. Independently we could update `gdtoolkit_4` to version 4.5.
