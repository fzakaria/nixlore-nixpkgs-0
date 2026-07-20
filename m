From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zapzap: 6.5.2.5 -> 7.0
Date: Mon, 20 Jul 2026 02:33:17 +0000
Message-ID: <543474.c5018251693@nixpkgs.nixlore.dev>
In-Reply-To: <543474@nixpkgs.nixlore.dev>
References: <543474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543474#issuecomment-5018251693
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To "fix" this, I think the best is to open upstream a PR to change the path to: `os.getenv("QTWEBENGINE_DICTIONARIES_PATH", os.path.join(os.path.expanduser("~"), ".local/share/zapzap/qtwebengine_dictionaries"));`
However, to actually get the dictionary (without asking the user to run something like `dictcli install en-US`) I don't know what is the best method. Maybe a separate derivation `zapzap-dictionaries`.
