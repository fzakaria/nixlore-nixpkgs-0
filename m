From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vk-bootstrap: 0.7 -> 1.4.335
Date: Sat, 07 Feb 2026 16:31:57 +0000
Message-ID: <487986.r3767383776@nixpkgs.nixlore.dev>
In-Reply-To: <487986@nixpkgs.nixlore.dev>
References: <487986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487986#pullrequestreview-3767383776
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps these deps are only required at check phase, consider moving them to `checkInputs`. Other than that LGTM!
