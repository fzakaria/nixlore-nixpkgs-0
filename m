From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 146 -> 151.1
Date: Fri, 25 Jul 2025 11:41:38 +0000
Message-ID: <427166.c3117478535@nixpkgs.nixlore.dev>
In-Reply-To: <427166@nixpkgs.nixlore.dev>
References: <427166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427166#issuecomment-3117478535
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see, a little higher in the logs: `Could not connect to the Gradle daemon.`. IIRC this is a known problem on darwin with `sandbox = true`.
