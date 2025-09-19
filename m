From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iconpack-obsidian: fix broken symlink
Date: Fri, 19 Sep 2025 14:24:44 +0000
Message-ID: <444154.r3245146083@nixpkgs.nixlore.dev>
In-Reply-To: <444154@nixpkgs.nixlore.dev>
References: <444154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444154#pullrequestreview-3245146083
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please consider running `preInstall` and `postInstall` hooks. Other than that, build succeeds and diff LGTM!
