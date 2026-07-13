From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: bring back `llama` binary
Date: Mon, 13 Jul 2026 13:02:16 +0000
Message-ID: <541066.c4958225448@nixpkgs.nixlore.dev>
In-Reply-To: <541066@nixpkgs.nixlore.dev>
References: <541066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541066#issuecomment-4958225448
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yuannan is it safe to backport it or nah?

should be okay, I can't see this doing any damage other than ppl expecting the old behavior which should have been removed or gated behind a warning message or something.

Question is if that is what we want to do now?

My current opinion is that it's pretty harmless even without a new warning, so if you are inclined to agree, lets do it :)
