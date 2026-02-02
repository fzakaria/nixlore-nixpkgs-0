From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraria-server: 1.4.5.0 -> 1.4.5.3
Date: Mon, 02 Feb 2026 15:38:10 +0000
Message-ID: <485637.c3835952223@nixpkgs.nixlore.dev>
In-Reply-To: <485637@nixpkgs.nixlore.dev>
References: <485637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485637#issuecomment-3835952223
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think #485058 is the better solution but adding an overlay to `auto-patchelf` causes the entire system to rebuild. That's why I'm currently using this PR.
