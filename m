From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-grip: 0.5.6 -> 0.9.0
Date: Tue, 14 Apr 2026 20:23:30 +0000
Message-ID: <510032.c4246885312@nixpkgs.nixlore.dev>
In-Reply-To: <510032@nixpkgs.nixlore.dev>
References: <510032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510032#issuecomment-4246885312
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heisfer Great observation! The update script was actually preventing an update by the bot, because it did not set vendor hash field. I removed it, following how other packages do which bot updates regularly.
