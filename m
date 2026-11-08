From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.watchdog: 6.0.0 -> 7.0.0"
Date: Sun, 08 Nov 2026 14:11:32 +0000
Message-ID: <584717.c6722532332@nixpkgs.nixlore.dev>
In-Reply-To: <584717@nixpkgs.nixlore.dev>
References: <584717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584717#issuecomment-6722532332
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I only found one, but I didn't check all >5000 packages that could break.. Here are the direct dependencies that aren't marked broken: `python3Packages.{cachier,bpython,cement,dramatiq,easywatch,home-assistant-chip-wheels,hupper,maestral,manim,mkdocs,nbdev,ndjson,nikola,pipx,rembg,pypiserver,pytest-watch,functions-framework,spyder,streamlit,watchdog-gevent,werkzeug}`

If they all build successfully I would be more confident in the update.
