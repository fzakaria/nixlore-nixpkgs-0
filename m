From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchers: add fetchFromHuggingFace
Date: Fri, 05 Jun 2026 09:47:55 +0000
Message-ID: <506303.c4630207527@nixpkgs.nixlore.dev>
In-Reply-To: <506303@nixpkgs.nixlore.dev>
References: <506303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506303#issuecomment-4630207527
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding XET support, would it make sense to start with an initial vesion requiring an argument `lfs = true`, and in the future add the support for XET enabled by the default `lfs = false` ?

`lfs = true` -> current implementation
`lfs = false` -> raise an error until implemented
`lfs unspecified` -> same as `lfs = false`
