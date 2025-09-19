From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli-bin: 0.4.0 -> 0.7.0-nightly.20250918.2722473a
Date: Fri, 19 Sep 2025 00:49:04 +0000
Message-ID: <444028.c3310117634@nixpkgs.nixlore.dev>
In-Reply-To: <444028@nixpkgs.nixlore.dev>
References: <444028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444028#issuecomment-3310117634
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is publishing preview and nightly builds as full releases instead of pre-releases (google-gemini/gemini-cli#7385).
This is causing the update script to pull the nightly build, which is not our intention.
Because of this, I'm closing this automatic update PR in favor of #443914. I'll update the script to track stable releases only.
