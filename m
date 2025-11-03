From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] graylog-6_0: 6.0.8 -> 6.0.14
Date: Mon, 03 Nov 2025 17:35:28 +0000
Message-ID: <439009.c3481725119@nixpkgs.nixlore.dev>
In-Reply-To: <439009@nixpkgs.nixlore.dev>
References: <439009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439009#issuecomment-3481725119
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are quite a few releases 6.2, 6.3, 7.0 and as per https://go2docs.graylog.org/current/setting_up_graylog/supported_versions.htm?tocpath=Changelogs%7C_____3

6.0 AND 6.1 are EOL as of today for regular users. Assuming nixpkgs version only supports regular users, we need those marked with meta.knownVulnerabilities on stable 25.05. And drop them both on unstable, and init 6.2, 6.3 and 7.0 versions for the 25.11 release.
