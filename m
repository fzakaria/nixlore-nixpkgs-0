From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: manually install icons and .desktop
Date: Mon, 06 Jul 2026 12:54:45 +0000
Message-ID: <538956.c4893018575@nixpkgs.nixlore.dev>
In-Reply-To: <538956@nixpkgs.nixlore.dev>
References: <538956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538956#issuecomment-4893018575
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we go with this manual approach to install these files into `/share`? The `substituteInPlace` may break for next updates: for master branch Mailspring, they include new fields: https://github.com/Foundry376/Mailspring/blob/4e42bfe185528ce0685573f3459233a47f57d588/app/build/resources/linux/Mailspring.desktop.in#L6

Should we use `--replace-warn` and add the new variables instead?
