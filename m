From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2026.9.18 -> 2026.10.3
Date: Wed, 07 Oct 2026 10:42:24 +0000
Message-ID: <571180.c6036235245@nixpkgs.nixlore.dev>
In-Reply-To: <571180@nixpkgs.nixlore.dev>
References: <571180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571180#issuecomment-6036235245
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin fails because of the sandbox (must be false, not relaxed) due to codesign, but this version upgrade does not introduce this (already the case on 2026.9.18)
