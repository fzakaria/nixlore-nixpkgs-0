From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openapv: 0.2.1.3 -> 1.1.2.0
Date: Thu, 08 Oct 2026 06:02:42 +0000
Message-ID: <571443.r5452234207@nixpkgs.nixlore.dev>
In-Reply-To: <571443@nixpkgs.nixlore.dev>
References: <571443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571443#pullrequestreview-5452234207
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

on top of 7dda3de9f044d550168727a7746d121ed2cb64ec, we stacked #567509 and this pr. on this stack, we built `openav` fine on all three major platforms, as well as `ffmpeg_8-headless`, `ffmpeg-headless`, `ffmpeg`, and `alvr` on x86_64-linux. that *should* cover all of the direct dependents.

with the diff and changelog + these builds, im happy with this. i'm a little skeptical of a stable backport across the update, but for unstable this should certainly be fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
