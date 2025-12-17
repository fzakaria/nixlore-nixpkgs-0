From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf: add --preserve-origin feature, add test
Date: Wed, 17 Dec 2025 13:48:54 +0000
Message-ID: <471666.r3587847641@nixpkgs.nixlore.dev>
In-Reply-To: <471666@nixpkgs.nixlore.dev>
References: <471666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471666#pullrequestreview-3587847641
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am unconvinced because the main goal is to avoid self-references, which is not a big deal AFAIU, but the spirit of autopatchelf is to adapt to most use cases, and if you see a need for it, I am happy to oblige :-). Especially given it's opt-in and well tested.

Out of curiosity, what is your use-case for removing self-references ?

Reviewed-by: layus <layus@users.noreply.github.com>
