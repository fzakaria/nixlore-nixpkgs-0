From: "istudyatuni" <istudyatuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: fix detection of available sessions
Date: Sun, 15 Feb 2026 15:57:26 +0000
Message-ID: <490452.c3904728693@nixpkgs.nixlore.dev>
In-Reply-To: <490452@nixpkgs.nixlore.dev>
References: <490452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490452#issuecomment-3904728693
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that regreet _is_ looking for XDG_DATA_DIRS, but it seems that this env is not set when running cage
