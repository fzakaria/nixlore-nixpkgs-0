From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/by-name-overlay: remove optimization TODO
Date: Tue, 21 Oct 2025 17:26:33 +0000
Message-ID: <454148.c3428053054@nixpkgs.nixlore.dev>
In-Reply-To: <454148@nixpkgs.nixlore.dev>
References: <454148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454148#issuecomment-3428053054
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have numbers for evaluating a *single* package? I would expect this to speed up evaluations of the entire package set, but potentially slow down picking out one `by-name` package. (Note that e.g. `nixpkgs#hello` will run into the flake evaluation cache and so is not a reliable measurement here.)
