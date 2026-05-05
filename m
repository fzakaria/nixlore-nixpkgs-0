From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.textual: 8.2.4 -> 8.2.5
Date: Tue, 05 May 2026 11:04:39 +0000
Message-ID: <515957.c4378638921@nixpkgs.nixlore.dev>
In-Reply-To: <515957@nixpkgs.nixlore.dev>
References: <515957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515957#issuecomment-4378638921
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinned the broken packages to use the previous textual version.
`mistral-vibe` will probably fix this soon by updating textual: https://github.com/mistralai/mistral-vibe/issues/651.
`harlequin` has been bit by breaking textual changes many times and they generally don't keep their dependencies up to date, relevant bot PR: https://github.com/tconbeer/harlequin/pull/931.
