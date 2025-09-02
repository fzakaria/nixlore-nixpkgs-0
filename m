From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: use `systemdLibs`, minor cleanup
Date: Tue, 02 Sep 2025 12:15:58 +0000
Message-ID: <439122.c3245074405@nixpkgs.nixlore.dev>
In-Reply-To: <439122@nixpkgs.nixlore.dev>
References: <439122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439122#issuecomment-3245074405
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw if you are interested in reducing the reverse closure of util-linux: The currently biggest consumers are qt6 `qtbase`, `xvfb-run` and `polkit`, everything else is less than 1k reverse dependencies. You might want to look into whether those can use minimal util-linux. I do expect polkit would want systemd/pam though.
