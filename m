From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixmon: init at 0.1.0
Date: Mon, 05 Jan 2026 02:23:49 +0000
Message-ID: <477014.r3625338774@nixpkgs.nixlore.dev>
In-Reply-To: <477014@nixpkgs.nixlore.dev>
References: <477014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477014#pullrequestreview-3625338774
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm by no means the authority on this, but this looks like it's far from ready for being packaged in nixpkgs.

Apart from the fact that the project itself is three weeks old and saw sweeping changes just _minutes_ before the nixpkgs PR was opened, the installation step appears to drop its files by method of heredoc, which in no way is a maintainable way of packaging in nixpkgs.
