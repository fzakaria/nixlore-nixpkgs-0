From: "cRolandoJr" <cRolandoJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boundary-desktop: init at 2.6.3
Date: Fri, 02 Oct 2026 01:55:09 +0000
Message-ID: <568712.c5944143777@nixpkgs.nixlore.dev>
In-Reply-To: <568712@nixpkgs.nixlore.dev>
References: <568712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568712#issuecomment-5944143777
X-GitHub-Login: cRolandoJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to 2.6.3 (latest on releases.hashicorp.com). Rebuilt and re-ran the runtime check against 2.6.0: libEGL dlopen failures, ERROR lines, GPU-process exits and GLib-GIO-CRITICAL are all 0. The one `net::ERR_FILE_NOT_FOUND` at startup is also present in 2.6.0 and the start screen loads normally.
