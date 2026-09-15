From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avd-fw: init at 0.1
Date: Tue, 15 Sep 2026 16:35:28 +0000
Message-ID: <560770.c5684116764@nixpkgs.nixlore.dev>
In-Reply-To: <560770@nixpkgs.nixlore.dev>
References: <560770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560770#issuecomment-5684116764
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I got it, it's `compressFirmwareZstd` (or `Xz`) that's inheriting the entire `meta`. Hmm that's certainly annoying. I'll see what I can do.
