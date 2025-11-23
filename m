From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity: 1.11.3 -> 1.11.5
Date: Sun, 23 Nov 2025 17:00:28 +0000
Message-ID: <464198.c3568153506@nixpkgs.nixlore.dev>
In-Reply-To: <464198@nixpkgs.nixlore.dev>
References: <464198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464198#issuecomment-3568153506
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This script with jsdoc provides examples of API fields. 

When user read the bash + jq script above:
* Does the user know the format returned by `https://antigravity-auto-updater-974169037036.us-central1.run.app/api/update/${targetSystem}/stable/latest`
* What the sha256 encoding of the fields looks like? is the sha256 field hex encoded, base64 encoded, base64 with the `sha256-` prefix, or hex with the `sha256-` prefix? Can the script reader immediately determine this? 
* Why can the URL be parsed using the regular expression `/\/antigravity\/stable\/([\d.]+)-[\d]+/.`? Why we need parse it from url rather than read it from API?

These `example:` and field descriptions may seem to redundant for you and me, the current maintainer, but they provide detailed examples for all subsequent newcome maintainers and are beneficial for long-term maintenance.
