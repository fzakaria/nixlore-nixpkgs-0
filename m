From: "john-shaffer" <john-shaffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Don't set DEPS_CLJ_TOOLS_DIR in wrapper
Date: Wed, 06 Aug 2025 21:20:17 +0000
Message-ID: <431575.c3161661228@nixpkgs.nixlore.dev>
In-Reply-To: <431575@nixpkgs.nixlore.dev>
References: <431575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431575#issuecomment-3161661228
X-GitHub-Login: john-shaffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked this against the repro and confirmed that it does allow the subprocess deps.clj to get its own separate version of clojure_tools.
