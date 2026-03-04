From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mihomo: add an option for processes info
Date: Wed, 04 Mar 2026 01:44:28 +0000
Message-ID: <436367.c3994707418@nixpkgs.nixlore.dev>
In-Reply-To: <436367@nixpkgs.nixlore.dev>
References: <436367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436367#issuecomment-3994707418
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'd want to remove `.` at the end because of how `mkEnableOption` is defined.
