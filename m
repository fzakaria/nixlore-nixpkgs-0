From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netexec: 1.4.0 -> 1.5.0
Date: Fri, 26 Dec 2025 19:56:17 +0000
Message-ID: <474254.c3693300157@nixpkgs.nixlore.dev>
In-Reply-To: <474254@nixpkgs.nixlore.dev>
References: <474254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474254#issuecomment-3693300157
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Need to check later what's going on with the config file rights. Since it is in the user's home folder it should not be supposed to be read only.

I just checked the file does also get created as read only on my end.

I just pushed a fix. The config file should be writable now.
