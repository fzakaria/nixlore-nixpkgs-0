From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix build version and commit info
Date: Mon, 11 Aug 2025 17:47:01 +0000
Message-ID: <432881.r3107009581@nixpkgs.nixlore.dev>
In-Reply-To: <432881@nixpkgs.nixlore.dev>
References: <432881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432881#pullrequestreview-3107009581
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Your goal is good, but this approach won't work in Nixpkgs because it mixes eval and build time. Look at preBuild phase to set a cmake variable then.
