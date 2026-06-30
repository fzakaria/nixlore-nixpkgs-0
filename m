From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcon: migrate to pcre2
Date: Tue, 30 Jun 2026 10:28:11 +0000
Message-ID: <533273.r4599492215@nixpkgs.nixlore.dev>
In-Reply-To: <533273@nixpkgs.nixlore.dev>
References: <533273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533273#pullrequestreview-4599492215
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The package builds without pcre, and the output is identical. Therefore we should remove it as a dependency.
