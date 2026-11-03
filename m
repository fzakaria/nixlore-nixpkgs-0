From: "onatustun" <onatustun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: 1.2.5.1 -> 1.3.1
Date: Tue, 03 Nov 2026 08:44:47 +0000
Message-ID: <552387.c6599198936@nixpkgs.nixlore.dev>
In-Reply-To: <552387@nixpkgs.nixlore.dev>
References: <552387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552387#issuecomment-6599198936
X-GitHub-Login: onatustun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/maziggy/bambuddy/blob/v1.2.5.7/backend/app/core/config.py

Without passing environment variables of DATA_DIR and LOG_DIR bambuddy will try write to the install directory. Which in this case is the read-only /nix/store. Make sure you pass environment variables of writable locations with appropriate permissions to the program.
