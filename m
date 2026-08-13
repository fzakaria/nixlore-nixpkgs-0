From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4b-tool: init at 0.5.2
Date: Thu, 13 Aug 2026 18:45:08 +0000
Message-ID: <550892.c5284972566@nixpkgs.nixlore.dev>
In-Reply-To: <550892@nixpkgs.nixlore.dev>
References: <550892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550892#issuecomment-5284972566
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some minor changes.
- A linter told me description shouldn't contain the package name.
- I added ffmpeg and mp4v2 as runtime deps
- Following #257324 the license changes if fdk-aac-encoder is used.
