From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-studio: remove hydraPlatforms to fix the merge bot
Date: Thu, 22 Oct 2026 08:48:21 +0000
Message-ID: <576723.c6336680455@nixpkgs.nixlore.dev>
In-Reply-To: <576723@nixpkgs.nixlore.dev>
References: <576723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576723#issuecomment-6336680455
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the unfree/proprietary license, its very likely that we are not allowed to re-distribute the package.

If there isn't a written statement that re-distribution of the binaries and data of the package is allowed, we cannot build it on Hydra.

(Also, other reasons include not making much sense to build on Hydra, since it's a cheap derivation, so it would only occupy space without any user-beneficial gains.)
