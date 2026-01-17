From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pandoralauncher: init at 2.7.3
Date: Sat, 17 Jan 2026 18:03:19 +0000
Message-ID: <479811.r3674312098@nixpkgs.nixlore.dev>
In-Reply-To: <479811@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811#pullrequestreview-3674312098
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

What I would suggest, is what @Hythera suggested. Which is splitting the actual building with the launcher in `-unwrapped` and then the runtime dependencies in the wrapped package. 

Please take some time to inspiration from `modrinth` (similar minecraft launcher written in tauri & probably better choice) & `prism` packages.
