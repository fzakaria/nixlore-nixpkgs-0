From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependecies, set mainProgram
Date: Mon, 02 Mar 2026 13:06:39 +0000
Message-ID: <462517.r3876065039@nixpkgs.nixlore.dev>
In-Reply-To: <462517@nixpkgs.nixlore.dev>
References: <462517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462517#pullrequestreview-3876065039
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With my changes applied, the `pillow-jpegxl-plugin` part looks good to me. I tested these changes with `komikku` `v1.104.0` which now depends on `pillow-jpegxl-plugin` (EDIT: `v1.105.0` has switched to `jxlpy`).

P.S. You might want to bump `pillow-jpegxl-plugin` to it's latest version: https://github.com/Isotr0py/pillow-jpegxl-plugin/releases/tag/v1.3.7.
