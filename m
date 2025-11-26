From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librechat: v0.7.9 -> v0.8.0
Date: Wed, 26 Nov 2025 15:59:09 +0000
Message-ID: <457011.c3582028325@nixpkgs.nixlore.dev>
In-Reply-To: <457011@nixpkgs.nixlore.dev>
References: <457011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457011#issuecomment-3582028325
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this qualifies for backporting to 25.11 as librechat interacts heavily with external APIs for which the update improves compatibility, while also (at a glance) not having any breaking changes from an operations point of view.
