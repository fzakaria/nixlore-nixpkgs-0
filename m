From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imgui: 1.91.4 -> 1.93.0, imtui: patch, dartsim: 6.15.0 -> 6.20.3
Date: Mon, 23 Nov 2026 10:50:49 +0000
Message-ID: <582140.r6020325172@nixpkgs.nixlore.dev>
In-Reply-To: <582140@nixpkgs.nixlore.dev>
References: <582140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582140#pullrequestreview-6020325172
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree with these changes.

Used and tested in my own PR https://github.com/NixOS/nixpkgs/pull/583190.
Also note that without this PR, `dartsim` no longer builds due to missing C++20 support.

Reviewed-by: arntanguy <arntanguy@users.noreply.github.com>
