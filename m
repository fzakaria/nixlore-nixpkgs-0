From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: use pathlib.Path where possible
Date: Tue, 19 Aug 2025 09:49:15 +0000
Message-ID: <434767.c3200038337@nixpkgs.nixlore.dev>
In-Reply-To: <434767@nixpkgs.nixlore.dev>
References: <434767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434767#issuecomment-3200038337
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not take the risk to backport this, I have seen changes to the systemd-boot backend failing in ways that we have difficulty to predict even with careful review, so I'd leave this in unstable.
