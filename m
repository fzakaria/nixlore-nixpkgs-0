From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-desktop-bin: init at 3.6.2
Date: Tue, 28 Apr 2026 19:57:57 +0000
Message-ID: <514489.rc3156819822@nixpkgs.nixlore.dev>
In-Reply-To: <514489.rc3156666528@nixpkgs.nixlore.dev>
References: <514489@nixpkgs.nixlore.dev> <514489.rc3156666528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514489#discussion_r3156819822
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop-bin/extract-assets.jq b/pkgs/by-name/gi/github-desktop-bin/extract-assets.jq

This is just an input file for [`jq`](https://jqlang.org/), a JSON processor. Normally you'd pass this as an argument on the commandline but this way of passing the script is ideal for long ones. See [Invoking jq](https://jqlang.org/manual/#invoking-jq:~:text=%2Df%20%2F%20%2D%2Dfrom%2Dfile%3A) :)
