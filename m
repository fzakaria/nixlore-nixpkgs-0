From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] processing: Use jogl from nixpkgs
Date: Wed, 01 Apr 2026 22:42:49 +0000
Message-ID: <502018.rc3025016898@nixpkgs.nixlore.dev>
In-Reply-To: <502018.rc3024902338@nixpkgs.nixlore.dev>
References: <502018@nixpkgs.nixlore.dev> <502018.rc3024902338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502018#discussion_r3025016898
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/deps.json b/pkgs/by-name/pr/processing/deps.json
> @@ -1127,10 +1071,6 @@
>     "jar": "sha256-jWPZLGbPlPtqixUoCQA51zQfoopQbx3xEytbS7St/dI=",
>     "pom": "sha256-/5OJLge2yN5cvikxonTv47vhrW5MHkiMhrbOU6zlwHk="
>    },
> -  "org/jetbrains/skiko#skiko-awt-runtime-linux-arm64/0.8.18": {

Right, thanks. I don't have an aarch64-linux system handy to verify, but those are the only "x64" entries.
