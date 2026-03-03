From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: Wayland dependencies
Date: Tue, 03 Mar 2026 14:00:20 +0000
Message-ID: <492016.c3991278390@nixpkgs.nixlore.dev>
In-Reply-To: <492016@nixpkgs.nixlore.dev>
References: <492016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492016#issuecomment-3991278390
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, could you please try if you can replace/fix the path to `libwayland-client.so.0` within the prePatch phase? E.g, like libpulse or libdbus
