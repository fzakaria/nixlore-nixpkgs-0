From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-minimal: init at 32.0.1
Date: Wed, 07 Jan 2026 17:43:46 +0000
Message-ID: <477807.c3720012716@nixpkgs.nixlore.dev>
In-Reply-To: <477807@nixpkgs.nixlore.dev>
References: <477807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477807#issuecomment-3720012716
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general  I'd like to see fewer package variants. Do we really expect this specific variant to have enough users to justify building it on Hydra, rather than allowing users to override it themselves and disable whatever they don't use (which might be more than just this)?
