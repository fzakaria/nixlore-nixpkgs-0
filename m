From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cyclonedx: fix rustc 1.90 error
Date: Wed, 19 Nov 2025 12:13:55 +0000
Message-ID: <462996.c3552371222@nixpkgs.nixlore.dev>
In-Reply-To: <462996@nixpkgs.nixlore.dev>
References: <462996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462996#issuecomment-3552371222
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a quick fix, I'd rather set `doChecks = false;` instead of patching.
