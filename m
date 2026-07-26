From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sun, 26 Jul 2026 23:36:45 +0000
Message-ID: <541813.c5085939125@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5085939125
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@staticdev all good questions. I have (maybe too much) indexed on pretty names for the plugins. I've updated the code to specify a bundleName identifier and updated all plugins as part of the builder refactor to use their upstream asset names for easier use.
