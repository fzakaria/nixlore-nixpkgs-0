From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qalculate-qt: 5.8.0 -> 5.8.1
Date: Tue, 28 Oct 2025 16:04:35 +0000
Message-ID: <456476.r3389602247@nixpkgs.nixlore.dev>
In-Reply-To: <456476@nixpkgs.nixlore.dev>
References: <456476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456476#pullrequestreview-3389602247
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code LGTM! Tested via `nix-shell -p '(import (fetchFromGitHub { owner = "NixOS"; repo = "nixpkgs"; rev = "pull/456476/head"; hash = "sha256-G7WcAdZpZPjc6RZb4yLXSHlULBxYrte89etwC1ZiWig="; }) {}).qalculate-qt'`, calculating `cos(1GWh/(c²×1kg))`, plotting `cos(1GWh/(c²×x×kg))`, works fine, too!! Thanks!!

Reviewed-by: MultisampledNight <MultisampledNight@users.noreply.github.com>
