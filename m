From: "Midar" <Midar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] objfw: 1.3.2 -> 1.4.1; add an option for ssl support; enable darwin
Date: Tue, 16 Sep 2025 16:17:54 +0000
Message-ID: <441043.c3299478891@nixpkgs.nixlore.dev>
In-Reply-To: <441043@nixpkgs.nixlore.dev>
References: <441043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441043#issuecomment-3299478891
X-GitHub-Login: Midar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This points to `CODESIGN` being set to the empty string. codesign is looked for during configure and part of the macOS SDK.
