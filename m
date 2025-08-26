From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-swap: init at 156, nixos/llama-swap: init module
Date: Tue, 26 Aug 2025 21:31:44 +0000
Message-ID: <431871.c3225798892@nixpkgs.nixlore.dev>
In-Reply-To: <431871@nixpkgs.nixlore.dev>
References: <431871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431871#issuecomment-3225798892
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

149 -> 150 changes all the hashes as it touches the ui. 154 just requires a source hash change. I've run 150 without issue for the last 2 weeks. 154 starts without issue and the changes upstream look straight forward. None of the changes after 149 are 'killer features' that require waiting on integrating before merging this PR.
