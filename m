From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.94.1 -> 1.95.0
Date: Fri, 17 Apr 2026 22:23:02 +0000
Message-ID: <510674.c4271668117@nixpkgs.nixlore.dev>
In-Reply-To: <510674@nixpkgs.nixlore.dev>
References: <510674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510674#issuecomment-4271668117
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try https://github.com/NixOS/nixpkgs/pull/510674#issuecomment-4271214850? `jq` should be able to do that with something like `with_entries(if .key == "files" then .value |= {} else . end)`
