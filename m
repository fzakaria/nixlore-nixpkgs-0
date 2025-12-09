From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] marksman: 2024-12-18 -> 2025-11-30
Date: Tue, 09 Dec 2025 09:14:25 +0000
Message-ID: <465158.r3556255448@nixpkgs.nixlore.dev>
In-Reply-To: <465158@nixpkgs.nixlore.dev>
References: <465158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465158#pullrequestreview-3556255448
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> The bot won't be able to handle a SDK/runtime dump; it mostly just does hashes.

It should, if `passthru.updateScript` is specified then the bot runs that.

However automatic update failed because the new version of the package requires a different dotnet version, those are not auto updated. You can view the logs for this erronous update at https://nixpkgs-update-logs.nix-community.org/marksman/2025-12-06.log or check auto update logs for other packages at https://nixpkgs-update-logs.nix-community.org/.
