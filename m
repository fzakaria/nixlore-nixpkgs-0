From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsertrix-crawler: init at 1.12.4
Date: Sat, 06 Jun 2026 05:46:53 +0000
Message-ID: <441904.c4637575227@nixpkgs.nixlore.dev>
In-Reply-To: <441904@nixpkgs.nixlore.dev>
References: <441904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441904#issuecomment-4637575227
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the wrapper script sets the browser environment variable to `lib.getExe google-chrome`, which *is* what the upstream project does. Though in Nixpkgs this is an issue, as `browsertrix-crawler` is open-source (AGPLv3), while `google-chrome` is unfree.
One option is to just not set the `BROWSER_*` environment variables in the wrapper script.
