From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podofo{,0}: fix darwin build with std::from_chars polyform
Date: Mon, 19 Oct 2026 16:21:17 +0000
Message-ID: <575763.c6271882293@nixpkgs.nixlore.dev>
In-Reply-To: <575763@nixpkgs.nixlore.dev>
References: <575763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575763#issuecomment-6271882293
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After checking hydra logs for each package affected: `podofo`, `podofo0` and `pdfmixtool` (also never built before) now build correctly on darwin. The others are unrelated to this PR.

`cie-middleware-linux` also never built before, and now fails due to network sandbox issues, also unrelated to this PR and an improvement.
