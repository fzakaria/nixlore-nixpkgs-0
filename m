From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Wed, 14 Jan 2026 15:02:07 +0000
Message-ID: <479368.c3749979606@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3749979606
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I'm not sure if disabling the auto updater adds any value. Strictly speaking it goes against the idea of NixOS, but we still only talk about the game launcher either way. You would still get the game updated, and probably want it that way. Disabling the launcher auto update in the end will give you something which reproducibly doesn't work, which is in fact reproducible, but not useful. The launcher updating is not going to brick your system
