From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdm: set run-dir to prevent erroneous creation of /var/run as directory if it does not exist
Date: Sun, 24 Aug 2025 09:03:34 +0000
Message-ID: <436175.c3217957425@nixpkgs.nixlore.dev>
In-Reply-To: <436175@nixpkgs.nixlore.dev>
References: <436175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436175#issuecomment-3217957425
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi run-dir will default to /run/gdm in https://github.com/GNOME/gdm/commit/2953c019574ff5acc5759997601a8333ab4c5a97
