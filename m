From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Thu, 16 Jul 2026 20:44:26 +0000
Message-ID: <534657.c4996412328@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4996412328
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add, if you want these files:
```
echo -e "AGENTS.md\nCLAUDE.md" >> .git/info/exclude && echo "Please read @CONTRIBUTING.md" | tee AGENTS.md CLAUDE.md
```
Here you go. No need to add it to our repository (although I also support just adding these to `.gitignore`)
