From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx11: fix libxcb not being in propagatedBuildInputs
Date: Wed, 06 Aug 2025 15:16:05 +0000
Message-ID: <431322.c3160595646@nixpkgs.nixlore.dev>
In-Reply-To: <431322@nixpkgs.nixlore.dev>
References: <431322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431322#issuecomment-3160595646
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They don't have to be checked individually. Usually when we find an improper propagation like this, the process is to just fix the cases you know about, and then we fix the others during the staging process as we see build failures. For example see #292568.
