From: "kakooch" <kakooch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper: init at 0.128.0
Date: Sun, 26 Jul 2026 21:06:40 +0000
Message-ID: <537919.c5085399866@nixpkgs.nixlore.dev>
In-Reply-To: <537919@nixpkgs.nixlore.dev>
References: <537919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537919#issuecomment-5085399866
X-GitHub-Login: kakooch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consolidating the Whisper CLI packaging onto #537432 (`whisper-cli`) as the single canonical PR. `whisper-cli` is the correct pname (plain `whisper` collides with the existing openai-whisper packages in nixpkgs). Closing this duplicate; #537432 is being updated to the current release (0.132.0) and carries the `Assisted-by:` disclosure per the contributor guidelines. Thanks!
