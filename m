From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crispy-doom: modernize
Date: Mon, 12 Oct 2026 13:54:50 +0000
Message-ID: <573185.c6125710971@nixpkgs.nixlore.dev>
In-Reply-To: <573185@nixpkgs.nixlore.dev>
References: <573185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573185#issuecomment-6125710971
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need to explicitly add `fluidsynth` since it's included in `SDL2_mixer`. It finds it during build `crispy-doom> checking for fluidsynth >= 2.2.0... yes`.
