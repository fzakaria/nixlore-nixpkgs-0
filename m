From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pipewire: pulseaudio socket owned by wrong group when systemWide = true
Date: Tue, 02 Dec 2025 07:37:47 +0000
Message-ID: <466987.c3600639870@nixpkgs.nixlore.dev>
In-Reply-To: <466987@nixpkgs.nixlore.dev>
References: <466987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466987#issuecomment-3600639870
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `audio` group is extremely overloaded at this point and should generally not be used.
