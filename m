From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.faiss-cpu: init 1.14.1
Date: Wed, 06 May 2026 22:49:50 +0000
Message-ID: <517463.c4392766383@nixpkgs.nixlore.dev>
In-Reply-To: <517463@nixpkgs.nixlore.dev>
References: <517463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517463#issuecomment-4392766383
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-linux` failure is due to a broken dependency (torchaudio), which this PR didn't touch
